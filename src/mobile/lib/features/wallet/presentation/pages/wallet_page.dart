import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/wallet.dart';
import '../bloc/wallet_bloc.dart';

// Paleta premium: preto, ouro, vibrantes
const _kGold = Color(0xFFD4AF37);
const _kGoldLight = Color(0xFFF4D03F);
const _kBlack = Color(0xFF0D0D0D);
const _kSurface = Color(0xFF1A1A1A);
const _kSurfaceElevated = Color(0xFF252525);
const _kVibrantCyan = Color(0xFF00D9FF);
const _kVibrantEmerald = Color(0xFF10B981);
const _kVibrantMagenta = Color(0xFFE040FB);
const _kTextMuted = Color(0xFF9E9E9E);

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  @override
  void initState() {
    super.initState();
    context.read<WalletBloc>().add(const WalletLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBlack,
      appBar: AppBar(
        title: const Text(
          'Carteira',
          style: TextStyle(
            color: _kGold,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: _kBlack,
      ),
      body: BlocBuilder<WalletBloc, WalletState>(
        builder: (context, state) {
          if (state is WalletLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(color: _kGold),
                  const SizedBox(height: 16),
                  Text(
                    'Carregando...',
                    style: TextStyle(color: _kTextMuted, fontSize: 14),
                  ),
                ],
              ),
            );
          }
          if (state is WalletError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline_rounded, size: 64, color: _kVibrantMagenta.withOpacity(0.8)),
                    const SizedBox(height: 24),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _kTextMuted),
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: () =>
                          context.read<WalletBloc>().add(const WalletLoadRequested()),
                      style: FilledButton.styleFrom(
                        backgroundColor: _kGold,
                        foregroundColor: _kBlack,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      ),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is WalletLoaded) {
            final balance = state.wallet?.balance ?? 0.0;
            final transactions = state.transactions;
            return RefreshIndicator(
              color: _kGold,
              backgroundColor: _kSurface,
              onRefresh: () async {
                context.read<WalletBloc>().add(const WalletLoadRequested());
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _PremiumBalanceCard(balance: balance),
                    const SizedBox(height: 32),
                    Text(
                      'Transações',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (transactions.isEmpty)
                      Container(
                        decoration: BoxDecoration(
                          color: _kSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _kSurfaceElevated, width: 1),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 48),
                        child: Column(
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 56,
                              color: _kGold.withOpacity(0.6),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Nenhuma transação',
                              style: TextStyle(
                                color: _kTextMuted,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ...transactions.asMap().entries.map((entry) {
                        final i = entry.key;
                        final t = entry.value;
                        return _PremiumTransactionTile(
                          transaction: t,
                          accentColor: [
                            _kVibrantCyan,
                            _kVibrantEmerald,
                            _kGold,
                            _kVibrantMagenta,
                          ][i % 4],
                        );
                      }),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _PremiumBalanceCard extends StatelessWidget {
  const _PremiumBalanceCard({required this.balance});

  final double balance;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _kSurface,
            _kSurfaceElevated,
          ],
        ),
        border: Border.all(
          color: _kGold.withOpacity(0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _kGold.withOpacity(0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_balance_wallet_rounded, color: _kGold, size: 20),
              const SizedBox(width: 8),
              Text(
                'Saldo total',
                style: TextStyle(
                  color: _kTextMuted,
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [_kGold, _kGoldLight],
            ).createShader(bounds),
            child: Text(
              DateFormatter.currency(balance),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.5,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumTransactionTile extends StatelessWidget {
  const _PremiumTransactionTile({
    required this.transaction,
    required this.accentColor,
  });

  final WalletTransaction transaction;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kSurfaceElevated, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.add_rounded,
            color: accentColor,
            size: 22,
          ),
        ),
        title: Text(
          DateFormatter.currency(transaction.amount),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${DateFormatter.toBrWithTime(transaction.createdAt)} • Contrato ${transaction.contractRequestId.substring(0, 8)}...',
            style: TextStyle(
              color: _kTextMuted,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
