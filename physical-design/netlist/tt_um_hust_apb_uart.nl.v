module tt_um_hust_apb_uart (clk,
    ena,
    rst_n,
    ui_in,
    uio_in,
    uio_oe,
    uio_out,
    uo_out);
 input clk;
 input ena;
 input rst_n;
 input [7:0] ui_in;
 input [7:0] uio_in;
 output [7:0] uio_oe;
 output [7:0] uio_out;
 output [7:0] uo_out;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire \paddr[2] ;
 wire \paddr[3] ;
 wire \paddr[4] ;
 wire \paddr[5] ;
 wire \pwdata[0] ;
 wire \pwdata[10] ;
 wire \pwdata[11] ;
 wire \pwdata[12] ;
 wire \pwdata[13] ;
 wire \pwdata[14] ;
 wire \pwdata[15] ;
 wire \pwdata[1] ;
 wire \pwdata[2] ;
 wire \pwdata[3] ;
 wire \pwdata[4] ;
 wire \pwdata[5] ;
 wire \pwdata[6] ;
 wire \pwdata[7] ;
 wire \pwdata[8] ;
 wire \pwdata[9] ;
 wire pwrite;
 wire net1;
 wire \u_apb_uart_core.data_bits[0] ;
 wire \u_apb_uart_core.data_bits[1] ;
 wire \u_apb_uart_core.div_frac[0] ;
 wire \u_apb_uart_core.div_frac[1] ;
 wire \u_apb_uart_core.div_frac[2] ;
 wire \u_apb_uart_core.div_frac[3] ;
 wire \u_apb_uart_core.div_int[0] ;
 wire \u_apb_uart_core.div_int[10] ;
 wire \u_apb_uart_core.div_int[11] ;
 wire \u_apb_uart_core.div_int[1] ;
 wire \u_apb_uart_core.div_int[2] ;
 wire \u_apb_uart_core.div_int[3] ;
 wire \u_apb_uart_core.div_int[4] ;
 wire \u_apb_uart_core.div_int[5] ;
 wire \u_apb_uart_core.div_int[6] ;
 wire \u_apb_uart_core.div_int[7] ;
 wire \u_apb_uart_core.div_int[8] ;
 wire \u_apb_uart_core.div_int[9] ;
 wire \u_apb_uart_core.irq ;
 wire \u_apb_uart_core.parity_en ;
 wire \u_apb_uart_core.parity_err ;
 wire \u_apb_uart_core.parity_type ;
 wire \u_apb_uart_core.rts_n ;
 wire \u_apb_uart_core.rx_data[0] ;
 wire \u_apb_uart_core.rx_data[1] ;
 wire \u_apb_uart_core.rx_data[2] ;
 wire \u_apb_uart_core.rx_data[3] ;
 wire \u_apb_uart_core.rx_data[4] ;
 wire \u_apb_uart_core.rx_data[5] ;
 wire \u_apb_uart_core.rx_data[6] ;
 wire \u_apb_uart_core.rx_data[7] ;
 wire \u_apb_uart_core.rx_dis ;
 wire \u_apb_uart_core.rx_done ;
 wire \u_apb_uart_core.rx_frame_err ;
 wire \u_apb_uart_core.rx_parity_err ;
 wire \u_apb_uart_core.rx_valid ;
 wire \u_apb_uart_core.soft_rst ;
 wire \u_apb_uart_core.stop_bits ;
 wire \u_apb_uart_core.tx ;
 wire \u_apb_uart_core.tx_data[0] ;
 wire \u_apb_uart_core.tx_data[1] ;
 wire \u_apb_uart_core.tx_data[2] ;
 wire \u_apb_uart_core.tx_data[3] ;
 wire \u_apb_uart_core.tx_data[4] ;
 wire \u_apb_uart_core.tx_data[5] ;
 wire \u_apb_uart_core.tx_data[6] ;
 wire \u_apb_uart_core.tx_data[7] ;
 wire \u_apb_uart_core.tx_dis ;
 wire \u_apb_uart_core.tx_done ;
 wire \u_apb_uart_core.u_apb_regs.frame_err ;
 wire \u_apb_uart_core.u_apb_regs.ier[0] ;
 wire \u_apb_uart_core.u_apb_regs.ier[1] ;
 wire \u_apb_uart_core.u_apb_regs.ier[2] ;
 wire \u_apb_uart_core.u_apb_regs.overrun ;
 wire \u_apb_uart_core.u_apb_regs.reset_hold ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[0] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[1] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[2] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[3] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[4] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[5] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[6] ;
 wire \u_apb_uart_core.u_apb_regs.rxdata[7] ;
 wire \u_apb_uart_core.u_apb_regs.soft_req ;
 wire \u_apb_uart_core.u_baud_gen.acc[0] ;
 wire \u_apb_uart_core.u_baud_gen.acc[1] ;
 wire \u_apb_uart_core.u_baud_gen.acc[2] ;
 wire \u_apb_uart_core.u_baud_gen.acc[3] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[0] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[10] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[11] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[1] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[2] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[3] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[4] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[5] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[6] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[7] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[8] ;
 wire \u_apb_uart_core.u_baud_gen.cnt[9] ;
 wire \u_apb_uart_core.u_cts_sync.meta ;
 wire \u_apb_uart_core.u_cts_sync.sync_ff ;
 wire \u_apb_uart_core.u_rx_sync.meta ;
 wire \u_apb_uart_core.u_rx_sync.sync_ff ;
 wire \u_apb_uart_core.u_uart_rx.bit_idx[0] ;
 wire \u_apb_uart_core.u_uart_rx.bit_idx[1] ;
 wire \u_apb_uart_core.u_uart_rx.bit_idx[2] ;
 wire \u_apb_uart_core.u_uart_rx.bit_idx[3] ;
 wire \u_apb_uart_core.u_uart_rx.parity_acc ;
 wire \u_apb_uart_core.u_uart_rx.reset_guard ;
 wire \u_apb_uart_core.u_uart_rx.rx_prev ;
 wire \u_apb_uart_core.u_uart_rx.state[0] ;
 wire \u_apb_uart_core.u_uart_rx.state[1] ;
 wire \u_apb_uart_core.u_uart_rx.state[2] ;
 wire \u_apb_uart_core.u_uart_rx.state[3] ;
 wire \u_apb_uart_core.u_uart_rx.state[4] ;
 wire \u_apb_uart_core.u_uart_rx.stop_idx ;
 wire \u_apb_uart_core.u_uart_rx.tick_cnt[0] ;
 wire \u_apb_uart_core.u_uart_rx.tick_cnt[1] ;
 wire \u_apb_uart_core.u_uart_rx.tick_cnt[2] ;
 wire \u_apb_uart_core.u_uart_rx.tick_cnt[3] ;
 wire \u_apb_uart_core.u_uart_tx.bit_idx[0] ;
 wire \u_apb_uart_core.u_uart_tx.bit_idx[1] ;
 wire \u_apb_uart_core.u_uart_tx.bit_idx[2] ;
 wire \u_apb_uart_core.u_uart_tx.bit_idx[3] ;
 wire \u_apb_uart_core.u_uart_tx.parity_bit ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[0] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[1] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[2] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[3] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[4] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[5] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[6] ;
 wire \u_apb_uart_core.u_uart_tx.shift_reg[7] ;
 wire \u_apb_uart_core.u_uart_tx.state[1] ;
 wire \u_apb_uart_core.u_uart_tx.state[2] ;
 wire \u_apb_uart_core.u_uart_tx.state[3] ;
 wire \u_apb_uart_core.u_uart_tx.state[4] ;
 wire \u_apb_uart_core.u_uart_tx.state[5] ;
 wire \u_apb_uart_core.u_uart_tx.stop_idx ;
 wire \u_apb_uart_core.u_uart_tx.tick_cnt[0] ;
 wire \u_apb_uart_core.u_uart_tx.tick_cnt[1] ;
 wire \u_apb_uart_core.u_uart_tx.tick_cnt[2] ;
 wire \u_apb_uart_core.u_uart_tx.tick_cnt[3] ;
 wire \u_spi2apb.apb_error ;
 wire \u_spi2apb.apb_state[0] ;
 wire \u_spi2apb.apb_state[1] ;
 wire \u_spi2apb.bit_count[0] ;
 wire \u_spi2apb.bit_count[1] ;
 wire \u_spi2apb.bit_count[2] ;
 wire \u_spi2apb.bit_count[3] ;
 wire \u_spi2apb.bit_count[4] ;
 wire \u_spi2apb.bit_count[5] ;
 wire \u_spi2apb.cmd[1] ;
 wire \u_spi2apb.cmd[2] ;
 wire \u_spi2apb.cmd[3] ;
 wire \u_spi2apb.cmd[4] ;
 wire \u_spi2apb.cmd[5] ;
 wire \u_spi2apb.cmd[6] ;
 wire \u_spi2apb.cmd[7] ;
 wire \u_spi2apb.cmd_err ;
 wire \u_spi2apb.data_shift[0] ;
 wire \u_spi2apb.data_shift[10] ;
 wire \u_spi2apb.data_shift[11] ;
 wire \u_spi2apb.data_shift[12] ;
 wire \u_spi2apb.data_shift[13] ;
 wire \u_spi2apb.data_shift[14] ;
 wire \u_spi2apb.data_shift[1] ;
 wire \u_spi2apb.data_shift[2] ;
 wire \u_spi2apb.data_shift[3] ;
 wire \u_spi2apb.data_shift[4] ;
 wire \u_spi2apb.data_shift[5] ;
 wire \u_spi2apb.data_shift[6] ;
 wire \u_spi2apb.data_shift[7] ;
 wire \u_spi2apb.data_shift[8] ;
 wire \u_spi2apb.data_shift[9] ;
 wire \u_spi2apb.miso_ff ;
 wire \u_spi2apb.read_data[0] ;
 wire \u_spi2apb.read_data[10] ;
 wire \u_spi2apb.read_data[11] ;
 wire \u_spi2apb.read_data[12] ;
 wire \u_spi2apb.read_data[13] ;
 wire \u_spi2apb.read_data[14] ;
 wire \u_spi2apb.read_data[15] ;
 wire \u_spi2apb.read_data[1] ;
 wire \u_spi2apb.read_data[2] ;
 wire \u_spi2apb.read_data[3] ;
 wire \u_spi2apb.read_data[4] ;
 wire \u_spi2apb.read_data[5] ;
 wire \u_spi2apb.read_data[6] ;
 wire \u_spi2apb.read_data[7] ;
 wire \u_spi2apb.read_data[8] ;
 wire \u_spi2apb.read_data[9] ;
 wire \u_spi2apb.request ;
 wire \u_spi2apb.sclk_prev ;
 wire \u_spi2apb.spi_miso ;
 wire \u_spi2apb.u_cs_sync.meta ;
 wire \u_spi2apb.u_cs_sync.sync_ff ;
 wire \u_spi2apb.u_mosi_sync.meta ;
 wire \u_spi2apb.u_mosi_sync.sync_ff ;
 wire \u_spi2apb.u_sclk_sync.meta ;
 wire \u_spi2apb.u_sclk_sync.sync_ff ;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net89;
 wire net90;
 wire net91;
 wire net92;
 wire net93;
 wire net94;
 wire net95;
 wire net96;
 wire net97;
 wire net98;
 wire net99;
 wire clknet_0_clk;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;
 wire net75;
 wire net76;
 wire net77;
 wire net78;
 wire net79;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net;
 wire clknet_4_0_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_2_0_clk;
 wire clknet_4_3_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_5_0_clk;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;
 wire clknet_5_0__leaf_clk;
 wire clknet_5_1__leaf_clk;
 wire clknet_5_2__leaf_clk;
 wire clknet_5_3__leaf_clk;
 wire clknet_5_4__leaf_clk;
 wire clknet_5_5__leaf_clk;
 wire clknet_5_6__leaf_clk;
 wire clknet_5_7__leaf_clk;
 wire clknet_5_8__leaf_clk;
 wire clknet_5_9__leaf_clk;
 wire clknet_5_10__leaf_clk;
 wire clknet_5_11__leaf_clk;
 wire clknet_5_12__leaf_clk;
 wire clknet_5_13__leaf_clk;
 wire clknet_5_14__leaf_clk;
 wire clknet_5_15__leaf_clk;
 wire clknet_5_16__leaf_clk;
 wire clknet_5_17__leaf_clk;
 wire clknet_5_18__leaf_clk;
 wire clknet_5_19__leaf_clk;
 wire clknet_5_20__leaf_clk;
 wire clknet_5_21__leaf_clk;
 wire clknet_5_22__leaf_clk;
 wire clknet_5_23__leaf_clk;
 wire clknet_5_24__leaf_clk;
 wire clknet_5_25__leaf_clk;
 wire clknet_5_26__leaf_clk;
 wire clknet_5_27__leaf_clk;
 wire clknet_5_28__leaf_clk;
 wire clknet_5_29__leaf_clk;
 wire clknet_5_30__leaf_clk;
 wire clknet_5_31__leaf_clk;
 wire eco_net_clock_west;
 wire eco_net_clock_east;
 wire eco_net_load_1;
 wire eco_net_load_2;
 wire eco_net_load_3;
 wire eco_net_load_4;
 wire eco_net_load_5;
 wire eco_net_load_6;
 wire eco_net_load_7;
 wire eco_net_load_8;
 wire eco_net_load_9;
 wire eco_net_load_10;
 wire eco_net_load_11;
 wire eco_net_load_12;
 wire eco_net_load_13;
 wire eco_net_load_14;
 wire eco_net_load_15;
 wire eco_net_load_16;
 wire eco_net_load_17;
 wire eco_net_load_18;
 wire eco_net_load_19;
 wire eco_net_load_20;
 wire eco_net_load_21;
 wire eco_net_load_22;
 wire eco_net_load_23;
 wire eco_net_load_24;
 wire eco_net_load_25;
 wire eco_net_load_26;
 wire eco_net_load_27;
 wire eco_net_load_28;
 wire eco_net_load_29;
 wire eco_net_load_30;
 wire eco_net_load_31;
 wire eco_net_nor_32;
 wire eco_net_nor_33;
 wire eco_net_nor_34;
 wire eco_net_nor_35;
 wire eco_net_nor_36;
 wire eco_net_nor_37;
 wire eco_net_nor_38;
 wire eco_net_nor_39;
 wire eco_net_nor_40;
 wire net100;
 wire net101;
 wire net102;
 wire net103;
 wire net104;
 wire net105;
 wire net106;
 wire net107;
 wire net108;
 wire net109;
 wire net110;
 wire net111;
 wire net112;
 wire net113;
 wire net114;
 wire net115;
 wire net116;
 wire net117;
 wire net118;
 wire net119;
 wire net120;
 wire net121;
 wire net122;
 wire net123;
 wire net124;
 wire net125;
 wire net126;
 wire net127;
 wire net128;
 wire net129;
 wire net130;
 wire net131;
 wire net132;
 wire net133;
 wire net134;
 wire net135;
 wire net136;
 wire net137;
 wire net138;
 wire net139;
 wire net140;
 wire net141;
 wire net142;
 wire net143;
 wire net144;
 wire net145;
 wire net146;
 wire net147;
 wire net148;
 wire net149;
 wire net150;
 wire net151;
 wire net152;
 wire net153;
 wire net154;
 wire net155;
 wire net156;
 wire net157;
 wire net158;
 wire net159;
 wire net160;
 wire net161;
 wire net162;
 wire net163;
 wire net164;
 wire net165;
 wire net166;
 wire net167;
 wire net168;
 wire net169;
 wire net170;
 wire net171;
 wire net172;
 wire net173;
 wire net174;
 wire net175;
 wire net176;
 wire net177;
 wire net178;
 wire net179;
 wire net180;
 wire net181;
 wire net182;
 wire net183;
 wire net184;
 wire net185;
 wire net186;
 wire net187;
 wire net188;
 wire net189;
 wire net190;
 wire net191;
 wire net192;
 wire net193;
 wire net194;
 wire net195;
 wire net196;
 wire net197;
 wire net198;
 wire net199;
 wire net200;
 wire net201;
 wire net202;
 wire net203;
 wire net204;
 wire net205;
 wire net206;
 wire net207;
 wire net208;
 wire net209;
 wire net210;
 wire net211;
 wire net212;
 wire net213;
 wire net214;
 wire net215;
 wire net216;
 wire net217;
 wire net218;
 wire net219;
 wire net220;
 wire net221;
 wire net222;
 wire net223;
 wire net224;
 wire net225;
 wire net226;
 wire net227;
 wire net228;
 wire net229;
 wire net230;
 wire net231;
 wire net232;
 wire net233;
 wire net234;
 wire net235;
 wire net236;
 wire net237;
 wire net238;
 wire net239;
 wire net240;
 wire net241;
 wire net242;
 wire net243;
 wire net244;
 wire net245;
 wire net246;
 wire net247;
 wire net248;
 wire net249;
 wire net250;
 wire net251;
 wire net252;
 wire net253;
 wire net254;
 wire net255;
 wire net256;
 wire net257;
 wire net258;
 wire net259;
 wire net260;
 wire net261;
 wire net262;
 wire net263;
 wire net264;
 wire net265;
 wire net266;
 wire net267;
 wire net268;
 wire net269;
 wire net270;
 wire net271;

 sky130_fd_sc_hd__diode_2 ANTENNA_1 (.DIODE(_0426_));
 sky130_fd_sc_hd__diode_2 ANTENNA_10 (.DIODE(net38));
 sky130_fd_sc_hd__diode_2 ANTENNA_11 (.DIODE(net68));
 sky130_fd_sc_hd__diode_2 ANTENNA_12 (.DIODE(net68));
 sky130_fd_sc_hd__diode_2 ANTENNA_13 (.DIODE(eco_net_nor_36));
 sky130_fd_sc_hd__diode_2 ANTENNA_14 (.DIODE(_0473_));
 sky130_fd_sc_hd__diode_2 ANTENNA_15 (.DIODE(_0473_));
 sky130_fd_sc_hd__diode_2 ANTENNA_16 (.DIODE(_0163_));
 sky130_fd_sc_hd__diode_2 ANTENNA_17 (.DIODE(_0274_));
 sky130_fd_sc_hd__diode_2 ANTENNA_18 (.DIODE(_0562_));
 sky130_fd_sc_hd__diode_2 ANTENNA_19 (.DIODE(_0610_));
 sky130_fd_sc_hd__diode_2 ANTENNA_2 (.DIODE(_0440_));
 sky130_fd_sc_hd__diode_2 ANTENNA_20 (.DIODE(_0611_));
 sky130_fd_sc_hd__diode_2 ANTENNA_21 (.DIODE(\u_apb_uart_core.u_uart_tx.state[2] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_22 (.DIODE(\u_spi2apb.data_shift[13] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_23 (.DIODE(net32));
 sky130_fd_sc_hd__diode_2 ANTENNA_24 (.DIODE(net73));
 sky130_fd_sc_hd__diode_2 ANTENNA_25 (.DIODE(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__diode_2 ANTENNA_3 (.DIODE(_0565_));
 sky130_fd_sc_hd__diode_2 ANTENNA_4 (.DIODE(\u_spi2apb.cmd[5] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_5 (.DIODE(\u_spi2apb.cmd[7] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_6 (.DIODE(\u_spi2apb.data_shift[2] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_7 (.DIODE(net3));
 sky130_fd_sc_hd__diode_2 ANTENNA_8 (.DIODE(net17));
 sky130_fd_sc_hd__diode_2 ANTENNA_9 (.DIODE(net27));
 sky130_fd_sc_hd__decap_3 FILLER_0_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_213 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_276 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_36 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_120 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_185 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_194 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_237 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_240 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_250 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_296 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_312 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_32 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_91 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_128 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_149 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_177 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_180 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_210 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_255 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_258 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_297 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_308 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_311 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_123 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_138 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_149 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_192 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_209 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_250 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_317 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_190 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_223 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_241 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_251 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_299 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_156 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_166 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_191 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_233 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_297 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_308 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_89 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_144 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_180 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_195 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_251 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_277 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_288 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_298 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_136 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_169 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_225 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_290 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_308 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_90 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_125 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_225 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_228 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_250 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_303 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_306 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_190 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_193 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_246 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_86 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_281 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_34 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_68 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_178 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_181 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_197 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_256 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_96 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_166 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_202 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_213 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_216 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_225 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_242 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_276 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_281 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_312 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_334 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_96 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_114 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_214 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_231 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_242 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_262 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_309 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_161 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_172 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_203 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_206 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_213 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_225 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_228 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_237 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_98 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_197 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_210 ();
 sky130_fd_sc_hd__decap_3 FILLER_24_220 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_26 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_282 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_167 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_204 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_207 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_216 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_247 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_250 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_298 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_195 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_232 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_62 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_100 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_175 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_178 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_222 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_307 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_138 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_162 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_205 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_25 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_261 ();
 sky130_fd_sc_hd__decap_3 FILLER_28_285 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_296 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_307 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_152 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_29_202 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_205 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_223 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_164 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_206 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_230 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_253 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_305 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_130 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_149 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_214 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_284 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_287 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_297 ();
 sky130_fd_sc_hd__decap_3 FILLER_30_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_31_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_254 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_54 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_87 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_13 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_287 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_297 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_32_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_334 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_59 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_103 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_110 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_133 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_136 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_20 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_33_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_115 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_309 ();
 sky130_fd_sc_hd__decap_3 FILLER_34_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_90 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_111 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_166 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_254 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_281 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_291 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_36_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_251 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_290 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_225 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_243 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_52 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_177 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_225 ();
 sky130_fd_sc_hd__fill_2 FILLER_38_253 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_279 ();
 sky130_fd_sc_hd__decap_3 FILLER_38_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_38_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_165 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_200 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_251 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_297 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_320 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_333 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_40 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_54 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_168 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_171 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_193 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_213 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_25 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_324 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_44 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_159 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_332 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_76 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_112 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_138 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_150 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_238 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_249 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_330 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_167 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_169 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_30 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_302 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_33 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_334 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_233 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_253 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_83 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_127 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_241 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_292 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_334 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_98 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_76 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Left_77 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Right_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_137 ();
 sky130_fd_sc_hd__inv_2 _0628_ (.A(pwrite),
    .Y(_0211_));
 sky130_fd_sc_hd__inv_2 _0629_ (.A(\paddr[3] ),
    .Y(_0212_));
 sky130_fd_sc_hd__inv_2 _0630_ (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[3] ),
    .Y(_0213_));
 sky130_fd_sc_hd__inv_2 _0631_ (.A(net233),
    .Y(_0214_));
 sky130_fd_sc_hd__inv_2 _0632_ (.A(\u_spi2apb.u_cs_sync.sync_ff ),
    .Y(_0215_));
 sky130_fd_sc_hd__inv_2 _0633_ (.A(\u_apb_uart_core.parity_en ),
    .Y(_0216_));
 sky130_fd_sc_hd__inv_2 _0634_ (.A(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .Y(_0217_));
 sky130_fd_sc_hd__inv_2 _0635_ (.A(\u_apb_uart_core.u_uart_rx.state[0] ),
    .Y(_0218_));
 sky130_fd_sc_hd__inv_2 _0636_ (.A(\u_apb_uart_core.stop_bits ),
    .Y(_0219_));
 sky130_fd_sc_hd__inv_2 _0637_ (.A(\u_spi2apb.bit_count[3] ),
    .Y(_0220_));
 sky130_fd_sc_hd__inv_2 _0638_ (.A(\u_spi2apb.bit_count[1] ),
    .Y(_0221_));
 sky130_fd_sc_hd__inv_2 _0639_ (.A(\u_spi2apb.cmd_err ),
    .Y(_0222_));
 sky130_fd_sc_hd__inv_2 _0640_ (.A(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .Y(_0223_));
 sky130_fd_sc_hd__and3b_2 _0641_ (.A_N(net4),
    .B(net38),
    .C(\u_spi2apb.miso_ff ),
    .X(\u_spi2apb.spi_miso ));
 sky130_fd_sc_hd__or4bb_2 _0642_ (.A(\u_spi2apb.apb_state[0] ),
    .B(\u_apb_uart_core.u_apb_regs.reset_hold ),
    .C_N(net65),
    .D_N(\u_spi2apb.apb_state[1] ),
    .X(_0224_));
 sky130_fd_sc_hd__inv_2 _0643_ (.A(_0224_),
    .Y(_0225_));
 sky130_fd_sc_hd__nor2_2 _0644_ (.A(\paddr[5] ),
    .B(\paddr[4] ),
    .Y(_0226_));
 sky130_fd_sc_hd__and3_2 _0645_ (.A(\paddr[2] ),
    .B(\paddr[3] ),
    .C(_0226_),
    .X(_0227_));
 sky130_fd_sc_hd__and4_2 _0646_ (.A(pwrite),
    .B(\pwdata[8] ),
    .C(_0225_),
    .D(_0227_),
    .X(\u_apb_uart_core.u_apb_regs.soft_req ));
 sky130_fd_sc_hd__nor2_2 _0647_ (.A(\u_apb_uart_core.u_apb_regs.reset_hold ),
    .B(\u_apb_uart_core.u_apb_regs.soft_req ),
    .Y(_0228_));
 sky130_fd_sc_hd__inv_2 _0648_ (.A(net24),
    .Y(\u_apb_uart_core.soft_rst ));
 sky130_fd_sc_hd__or2_2 _0649_ (.A(\u_apb_uart_core.u_cts_sync.meta ),
    .B(net17),
    .X(_0029_));
 sky130_fd_sc_hd__or2_2 _0650_ (.A(net3),
    .B(net18),
    .X(_0028_));
 sky130_fd_sc_hd__or2_2 _0651_ (.A(\u_apb_uart_core.u_rx_sync.meta ),
    .B(net18),
    .X(_0031_));
 sky130_fd_sc_hd__or2_2 _0652_ (.A(net2),
    .B(net18),
    .X(_0030_));
 sky130_fd_sc_hd__nand2_2 _0653_ (.A(\u_apb_uart_core.u_uart_tx.state[5] ),
    .B(net24),
    .Y(_0229_));
 sky130_fd_sc_hd__and2_2 _0654_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(\u_apb_uart_core.data_bits[1] ),
    .X(_0230_));
 sky130_fd_sc_hd__nand2_2 _0655_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(\u_apb_uart_core.data_bits[1] ),
    .Y(_0231_));
 sky130_fd_sc_hd__or2_2 _0656_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(\u_apb_uart_core.data_bits[1] ),
    .X(_0232_));
 sky130_fd_sc_hd__and2_2 _0657_ (.A(_0231_),
    .B(_0232_),
    .X(_0233_));
 sky130_fd_sc_hd__xnor2_2 _0658_ (.A(\u_apb_uart_core.u_uart_tx.bit_idx[1] ),
    .B(_0233_),
    .Y(_0234_));
 sky130_fd_sc_hd__xor2_2 _0659_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .X(_0235_));
 sky130_fd_sc_hd__and3b_2 _0660_ (.A_N(\u_apb_uart_core.u_uart_tx.bit_idx[2] ),
    .B(\u_apb_uart_core.u_uart_tx.bit_idx[3] ),
    .C(_0230_),
    .X(_0236_));
 sky130_fd_sc_hd__and3b_2 _0661_ (.A_N(\u_apb_uart_core.u_uart_tx.bit_idx[3] ),
    .B(_0231_),
    .C(\u_apb_uart_core.u_uart_tx.bit_idx[2] ),
    .X(_0237_));
 sky130_fd_sc_hd__o211a_2 _0662_ (.A1(_0236_),
    .A2(_0237_),
    .B1(_0234_),
    .C1(_0235_),
    .X(_0238_));
 sky130_fd_sc_hd__and3_2 _0663_ (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ),
    .B(\u_apb_uart_core.u_uart_tx.tick_cnt[1] ),
    .C(\u_apb_uart_core.u_uart_tx.tick_cnt[2] ),
    .X(_0239_));
 sky130_fd_sc_hd__nand2_2 _0664_ (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[3] ),
    .B(_0239_),
    .Y(_0240_));
 sky130_fd_sc_hd__and4bb_2 _0665_ (.A_N(\paddr[3] ),
    .B_N(\paddr[5] ),
    .C(\paddr[4] ),
    .D(\paddr[2] ),
    .X(_0241_));
 sky130_fd_sc_hd__inv_2 _0666_ (.A(net36),
    .Y(_0242_));
 sky130_fd_sc_hd__a31o_2 _0667_ (.A1(pwrite),
    .A2(\pwdata[8] ),
    .A3(_0227_),
    .B1(_0224_),
    .X(_0243_));
 sky130_fd_sc_hd__or2_2 _0668_ (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .B(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ),
    .X(_0244_));
 sky130_fd_sc_hd__or3_2 _0669_ (.A(_0213_),
    .B(\u_apb_uart_core.u_uart_rx.tick_cnt[2] ),
    .C(_0244_),
    .X(_0245_));
 sky130_fd_sc_hd__inv_2 _0670_ (.A(_0245_),
    .Y(_0246_));
 sky130_fd_sc_hd__or4_2 _0671_ (.A(\u_apb_uart_core.u_uart_rx.state[2] ),
    .B(\u_apb_uart_core.u_uart_rx.state[4] ),
    .C(\u_apb_uart_core.u_uart_rx.state[1] ),
    .D(\u_apb_uart_core.rx_valid ),
    .X(_0247_));
 sky130_fd_sc_hd__a31oi_2 _0672_ (.A1(\u_apb_uart_core.u_uart_rx.tick_cnt[3] ),
    .A2(\u_apb_uart_core.u_uart_rx.state[3] ),
    .A3(_0245_),
    .B1(_0247_),
    .Y(_0248_));
 sky130_fd_sc_hd__inv_2 _0673_ (.A(_0248_),
    .Y(_0249_));
 sky130_fd_sc_hd__and3b_2 _0674_ (.A_N(\paddr[2] ),
    .B(\paddr[3] ),
    .C(_0226_),
    .X(_0250_));
 sky130_fd_sc_hd__inv_2 _0675_ (.A(_0250_),
    .Y(_0251_));
 sky130_fd_sc_hd__o2bb2a_2 _0676_ (.A1_N(\u_apb_uart_core.tx_done ),
    .A2_N(_0248_),
    .B1(_0250_),
    .B2(net36),
    .X(_0252_));
 sky130_fd_sc_hd__and3b_2 _0677_ (.A_N(\paddr[2] ),
    .B(_0212_),
    .C(_0226_),
    .X(_0253_));
 sky130_fd_sc_hd__or4_2 _0678_ (.A(\paddr[2] ),
    .B(\paddr[3] ),
    .C(\paddr[5] ),
    .D(\paddr[4] ),
    .X(_0254_));
 sky130_fd_sc_hd__nand2_2 _0679_ (.A(\pwdata[0] ),
    .B(_0227_),
    .Y(_0255_));
 sky130_fd_sc_hd__a21oi_2 _0680_ (.A1(_0254_),
    .A2(_0255_),
    .B1(\u_apb_uart_core.tx_done ),
    .Y(_0256_));
 sky130_fd_sc_hd__or4_2 _0681_ (.A(\pwdata[2] ),
    .B(\pwdata[5] ),
    .C(\pwdata[4] ),
    .D(\pwdata[7] ),
    .X(_0257_));
 sky130_fd_sc_hd__or4_2 _0682_ (.A(\pwdata[8] ),
    .B(\pwdata[1] ),
    .C(\pwdata[0] ),
    .D(\pwdata[3] ),
    .X(_0258_));
 sky130_fd_sc_hd__or4_2 _0683_ (.A(\pwdata[6] ),
    .B(\pwdata[9] ),
    .C(\pwdata[11] ),
    .D(\pwdata[10] ),
    .X(_0259_));
 sky130_fd_sc_hd__or3b_2 _0684_ (.A(\paddr[2] ),
    .B(\paddr[5] ),
    .C_N(\paddr[4] ),
    .X(_0260_));
 sky130_fd_sc_hd__nor2_2 _0685_ (.A(\paddr[3] ),
    .B(_0260_),
    .Y(_0261_));
 sky130_fd_sc_hd__and3_2 _0686_ (.A(\paddr[2] ),
    .B(_0212_),
    .C(_0226_),
    .X(_0262_));
 sky130_fd_sc_hd__or4_2 _0687_ (.A(_0242_),
    .B(_0257_),
    .C(_0258_),
    .D(_0259_),
    .X(_0263_));
 sky130_fd_sc_hd__or3b_2 _0688_ (.A(eco_net_nor_32),
    .B(_0262_),
    .C_N(_0263_),
    .X(_0264_));
 sky130_fd_sc_hd__or3_2 _0689_ (.A(_0252_),
    .B(_0256_),
    .C(_0264_),
    .X(_0265_));
 sky130_fd_sc_hd__a31o_2 _0690_ (.A1(\paddr[2] ),
    .A2(\paddr[3] ),
    .A3(\paddr[4] ),
    .B1(\paddr[5] ),
    .X(_0266_));
 sky130_fd_sc_hd__a21oi_2 _0691_ (.A1(pwrite),
    .A2(_0265_),
    .B1(_0266_),
    .Y(_0267_));
 sky130_fd_sc_hd__or4_2 _0692_ (.A(_0211_),
    .B(_0243_),
    .C(_0265_),
    .D(_0266_),
    .X(_0268_));
 sky130_fd_sc_hd__nor2_4 _0693_ (.A(_0242_),
    .B(_0268_),
    .Y(_0269_));
 sky130_fd_sc_hd__or2_2 _0694_ (.A(_0242_),
    .B(_0268_),
    .X(_0270_));
 sky130_fd_sc_hd__nor2_2 _0695_ (.A(eco_net_load_11),
    .B(eco_net_load_9),
    .Y(_0271_));
 sky130_fd_sc_hd__nand2_2 _0696_ (.A(net23),
    .B(_0270_),
    .Y(_0272_));
 sky130_fd_sc_hd__and2_2 _0697_ (.A(\u_apb_uart_core.u_baud_gen.acc[3] ),
    .B(\u_apb_uart_core.div_frac[3] ),
    .X(_0273_));
 sky130_fd_sc_hd__nand2_2 _0698_ (.A(\u_apb_uart_core.u_baud_gen.acc[2] ),
    .B(\u_apb_uart_core.div_frac[2] ),
    .Y(_0274_));
 sky130_fd_sc_hd__or2_2 _0699_ (.A(\u_apb_uart_core.u_baud_gen.acc[2] ),
    .B(\u_apb_uart_core.div_frac[2] ),
    .X(_0275_));
 sky130_fd_sc_hd__nand2_2 _0700_ (.A(_0274_),
    .B(_0275_),
    .Y(_0276_));
 sky130_fd_sc_hd__and2_2 _0701_ (.A(\u_apb_uart_core.u_baud_gen.acc[1] ),
    .B(\u_apb_uart_core.div_frac[1] ),
    .X(_0277_));
 sky130_fd_sc_hd__nand2_2 _0702_ (.A(\u_apb_uart_core.u_baud_gen.acc[1] ),
    .B(\u_apb_uart_core.div_frac[1] ),
    .Y(_0278_));
 sky130_fd_sc_hd__or2_2 _0703_ (.A(\u_apb_uart_core.u_baud_gen.acc[1] ),
    .B(\u_apb_uart_core.div_frac[1] ),
    .X(_0279_));
 sky130_fd_sc_hd__and4_2 _0704_ (.A(\u_apb_uart_core.u_baud_gen.acc[0] ),
    .B(\u_apb_uart_core.div_frac[0] ),
    .C(_0278_),
    .D(_0279_),
    .X(_0280_));
 sky130_fd_sc_hd__a31o_2 _0705_ (.A1(\u_apb_uart_core.u_baud_gen.acc[0] ),
    .A2(\u_apb_uart_core.div_frac[0] ),
    .A3(_0279_),
    .B1(_0277_),
    .X(_0281_));
 sky130_fd_sc_hd__a21bo_2 _0706_ (.A1(_0275_),
    .A2(_0281_),
    .B1_N(_0274_),
    .X(_0282_));
 sky130_fd_sc_hd__or2_2 _0707_ (.A(\u_apb_uart_core.u_baud_gen.acc[3] ),
    .B(\u_apb_uart_core.div_frac[3] ),
    .X(_0283_));
 sky130_fd_sc_hd__and2b_2 _0708_ (.A_N(net35),
    .B(_0283_),
    .X(_0284_));
 sky130_fd_sc_hd__a21oi_2 _0709_ (.A1(eco_net_load_17),
    .A2(_0283_),
    .B1(eco_net_load_20),
    .Y(_0285_));
 sky130_fd_sc_hd__a21o_2 _0710_ (.A1(eco_net_load_17),
    .A2(_0283_),
    .B1(eco_net_load_20),
    .X(_0286_));
 sky130_fd_sc_hd__or3_2 _0711_ (.A(\u_apb_uart_core.div_int[0] ),
    .B(\u_apb_uart_core.div_int[1] ),
    .C(\u_apb_uart_core.div_int[2] ),
    .X(_0287_));
 sky130_fd_sc_hd__a211o_2 _0712_ (.A1(net30),
    .A2(_0284_),
    .B1(_0287_),
    .C1(net35),
    .X(_0288_));
 sky130_fd_sc_hd__or4_2 _0713_ (.A(\u_apb_uart_core.div_int[0] ),
    .B(\u_apb_uart_core.div_int[1] ),
    .C(\u_apb_uart_core.div_int[2] ),
    .D(\u_apb_uart_core.div_int[3] ),
    .X(_0289_));
 sky130_fd_sc_hd__a211o_2 _0714_ (.A1(eco_net_load_17),
    .A2(_0283_),
    .B1(_0289_),
    .C1(eco_net_load_20),
    .X(_0290_));
 sky130_fd_sc_hd__or2_2 _0715_ (.A(\u_apb_uart_core.div_int[4] ),
    .B(_0290_),
    .X(_0291_));
 sky130_fd_sc_hd__xor2_2 _0716_ (.A(\u_apb_uart_core.div_int[4] ),
    .B(_0290_),
    .X(_0292_));
 sky130_fd_sc_hd__xnor2_2 _0717_ (.A(\u_apb_uart_core.u_baud_gen.cnt[4] ),
    .B(_0292_),
    .Y(_0293_));
 sky130_fd_sc_hd__nor3_2 _0718_ (.A(\u_apb_uart_core.div_int[4] ),
    .B(\u_apb_uart_core.div_int[5] ),
    .C(_0289_),
    .Y(_0294_));
 sky130_fd_sc_hd__or3_2 _0719_ (.A(\u_apb_uart_core.div_int[4] ),
    .B(\u_apb_uart_core.div_int[5] ),
    .C(_0289_),
    .X(_0295_));
 sky130_fd_sc_hd__or2_2 _0720_ (.A(\u_apb_uart_core.div_int[6] ),
    .B(\u_apb_uart_core.div_int[7] ),
    .X(_0296_));
 sky130_fd_sc_hd__or4_2 _0721_ (.A(\u_apb_uart_core.div_int[4] ),
    .B(\u_apb_uart_core.div_int[5] ),
    .C(_0289_),
    .D(_0296_),
    .X(_0297_));
 sky130_fd_sc_hd__or3_2 _0722_ (.A(\u_apb_uart_core.div_int[8] ),
    .B(\u_apb_uart_core.div_int[9] ),
    .C(_0297_),
    .X(_0298_));
 sky130_fd_sc_hd__a211o_2 _0723_ (.A1(net30),
    .A2(_0284_),
    .B1(_0298_),
    .C1(net35),
    .X(_0299_));
 sky130_fd_sc_hd__a211o_2 _0724_ (.A1(net30),
    .A2(_0284_),
    .B1(_0297_),
    .C1(eco_net_load_20),
    .X(_0300_));
 sky130_fd_sc_hd__a2111o_2 _0725_ (.A1(net30),
    .A2(_0284_),
    .B1(_0297_),
    .C1(net35),
    .D1(\u_apb_uart_core.div_int[8] ),
    .X(_0301_));
 sky130_fd_sc_hd__a21boi_2 _0726_ (.A1(\u_apb_uart_core.div_int[9] ),
    .A2(_0301_),
    .B1_N(_0299_),
    .Y(_0302_));
 sky130_fd_sc_hd__xnor2_2 _0727_ (.A(\u_apb_uart_core.u_baud_gen.cnt[9] ),
    .B(_0302_),
    .Y(_0303_));
 sky130_fd_sc_hd__a2111o_2 _0728_ (.A1(net30),
    .A2(_0283_),
    .B1(_0298_),
    .C1(net35),
    .D1(\u_apb_uart_core.div_int[10] ),
    .X(_0304_));
 sky130_fd_sc_hd__xor2_2 _0729_ (.A(\u_apb_uart_core.div_int[10] ),
    .B(_0299_),
    .X(_0305_));
 sky130_fd_sc_hd__xor2_2 _0730_ (.A(\u_apb_uart_core.div_int[8] ),
    .B(_0300_),
    .X(_0306_));
 sky130_fd_sc_hd__o22ai_2 _0731_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .A2(_0305_),
    .B1(_0306_),
    .B2(\u_apb_uart_core.u_baud_gen.cnt[8] ),
    .Y(_0307_));
 sky130_fd_sc_hd__a211o_2 _0732_ (.A1(eco_net_load_17),
    .A2(_0284_),
    .B1(\u_apb_uart_core.div_int[0] ),
    .C1(eco_net_load_20),
    .X(_0308_));
 sky130_fd_sc_hd__a2111o_2 _0733_ (.A1(eco_net_load_17),
    .A2(_0284_),
    .B1(\u_apb_uart_core.div_int[0] ),
    .C1(\u_apb_uart_core.div_int[1] ),
    .D1(_0273_),
    .X(_0309_));
 sky130_fd_sc_hd__xor2_2 _0734_ (.A(\u_apb_uart_core.div_int[1] ),
    .B(_0308_),
    .X(_0310_));
 sky130_fd_sc_hd__a2bb2o_2 _0735_ (.A1_N(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .A2_N(_0310_),
    .B1(_0305_),
    .B2(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .X(_0311_));
 sky130_fd_sc_hd__xor2_2 _0736_ (.A(\u_apb_uart_core.div_int[3] ),
    .B(_0288_),
    .X(_0312_));
 sky130_fd_sc_hd__a221o_2 _0737_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[8] ),
    .A2(_0306_),
    .B1(_0312_),
    .B2(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .C1(_0311_),
    .X(_0313_));
 sky130_fd_sc_hd__or4_2 _0738_ (.A(_0293_),
    .B(_0303_),
    .C(_0307_),
    .D(_0313_),
    .X(_0314_));
 sky130_fd_sc_hd__a22o_2 _0739_ (.A1(\u_apb_uart_core.div_int[5] ),
    .A2(_0291_),
    .B1(_0294_),
    .B2(_0285_),
    .X(_0315_));
 sky130_fd_sc_hd__xor2_2 _0740_ (.A(\u_apb_uart_core.u_baud_gen.cnt[5] ),
    .B(_0315_),
    .X(_0316_));
 sky130_fd_sc_hd__xor2_2 _0741_ (.A(\u_apb_uart_core.u_baud_gen.cnt[11] ),
    .B(\u_apb_uart_core.div_int[11] ),
    .X(_0317_));
 sky130_fd_sc_hd__xnor2_2 _0742_ (.A(_0304_),
    .B(_0317_),
    .Y(_0318_));
 sky130_fd_sc_hd__and3b_2 _0743_ (.A_N(\u_apb_uart_core.div_int[6] ),
    .B(_0285_),
    .C(_0294_),
    .X(_0319_));
 sky130_fd_sc_hd__xnor2_2 _0744_ (.A(\u_apb_uart_core.u_baud_gen.cnt[7] ),
    .B(\u_apb_uart_core.div_int[7] ),
    .Y(_0320_));
 sky130_fd_sc_hd__or4_2 _0745_ (.A(\u_apb_uart_core.div_int[6] ),
    .B(_0286_),
    .C(_0295_),
    .D(_0320_),
    .X(_0321_));
 sky130_fd_sc_hd__o31ai_2 _0746_ (.A1(\u_apb_uart_core.div_int[6] ),
    .A2(_0286_),
    .A3(_0295_),
    .B1(_0320_),
    .Y(_0322_));
 sky130_fd_sc_hd__a21oi_2 _0747_ (.A1(_0321_),
    .A2(_0322_),
    .B1(_0318_),
    .Y(_0323_));
 sky130_fd_sc_hd__nand2_2 _0748_ (.A(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .B(_0310_),
    .Y(_0324_));
 sky130_fd_sc_hd__o211ai_2 _0749_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .A2(_0312_),
    .B1(_0323_),
    .C1(_0324_),
    .Y(_0325_));
 sky130_fd_sc_hd__o21a_2 _0750_ (.A1(_0286_),
    .A2(_0295_),
    .B1(\u_apb_uart_core.div_int[6] ),
    .X(_0326_));
 sky130_fd_sc_hd__o21ai_2 _0751_ (.A1(_0319_),
    .A2(_0326_),
    .B1(\u_apb_uart_core.u_baud_gen.cnt[6] ),
    .Y(_0327_));
 sky130_fd_sc_hd__or3_2 _0752_ (.A(\u_apb_uart_core.u_baud_gen.cnt[6] ),
    .B(_0319_),
    .C(_0326_),
    .X(_0328_));
 sky130_fd_sc_hd__xor2_2 _0753_ (.A(\u_apb_uart_core.u_baud_gen.cnt[2] ),
    .B(\u_apb_uart_core.div_int[2] ),
    .X(_0329_));
 sky130_fd_sc_hd__xnor2_2 _0754_ (.A(_0309_),
    .B(_0329_),
    .Y(_0330_));
 sky130_fd_sc_hd__xnor2_2 _0755_ (.A(\u_apb_uart_core.div_int[0] ),
    .B(_0285_),
    .Y(_0331_));
 sky130_fd_sc_hd__xnor2_2 _0756_ (.A(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .B(_0331_),
    .Y(_0332_));
 sky130_fd_sc_hd__a211o_2 _0757_ (.A1(_0327_),
    .A2(_0328_),
    .B1(_0330_),
    .C1(_0332_),
    .X(_0333_));
 sky130_fd_sc_hd__or3_2 _0758_ (.A(_0316_),
    .B(_0325_),
    .C(_0333_),
    .X(_0334_));
 sky130_fd_sc_hd__nor3_2 _0759_ (.A(_0272_),
    .B(_0314_),
    .C(_0334_),
    .Y(_0335_));
 sky130_fd_sc_hd__a21o_2 _0760_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .A2(_0312_),
    .B1(_0318_),
    .X(_0336_));
 sky130_fd_sc_hd__or4b_2 _0761_ (.A(_0303_),
    .B(_0332_),
    .C(_0336_),
    .D_N(_0324_),
    .X(_0337_));
 sky130_fd_sc_hd__a21o_2 _0762_ (.A1(_0327_),
    .A2(_0328_),
    .B1(_0293_),
    .X(_0338_));
 sky130_fd_sc_hd__xnor2_2 _0763_ (.A(\u_apb_uart_core.u_baud_gen.cnt[8] ),
    .B(_0306_),
    .Y(_0339_));
 sky130_fd_sc_hd__a21o_2 _0764_ (.A1(_0321_),
    .A2(_0322_),
    .B1(_0330_),
    .X(_0340_));
 sky130_fd_sc_hd__o22ai_2 _0765_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .A2(_0305_),
    .B1(_0310_),
    .B2(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .Y(_0341_));
 sky130_fd_sc_hd__a2bb2o_2 _0766_ (.A1_N(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .A2_N(_0312_),
    .B1(_0305_),
    .B2(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .X(_0342_));
 sky130_fd_sc_hd__or4_2 _0767_ (.A(_0339_),
    .B(_0340_),
    .C(_0341_),
    .D(_0342_),
    .X(_0343_));
 sky130_fd_sc_hd__or4_2 _0768_ (.A(_0316_),
    .B(_0337_),
    .C(_0338_),
    .D(_0343_),
    .X(_0344_));
 sky130_fd_sc_hd__or2_2 _0769_ (.A(_0272_),
    .B(_0344_),
    .X(_0345_));
 sky130_fd_sc_hd__nor2_2 _0770_ (.A(_0240_),
    .B(net11),
    .Y(_0346_));
 sky130_fd_sc_hd__or2_2 _0771_ (.A(_0240_),
    .B(net11),
    .X(_0347_));
 sky130_fd_sc_hd__a21oi_2 _0772_ (.A1(_0238_),
    .A2(eco_net_nor_35),
    .B1(_0229_),
    .Y(_0348_));
 sky130_fd_sc_hd__a21o_2 _0773_ (.A1(net163),
    .A2(eco_net_nor_35),
    .B1(_0348_),
    .X(_0010_));
 sky130_fd_sc_hd__nand2_2 _0774_ (.A(\u_apb_uart_core.u_uart_tx.state[4] ),
    .B(net24),
    .Y(_0349_));
 sky130_fd_sc_hd__nor2_2 _0775_ (.A(_0219_),
    .B(\u_apb_uart_core.u_uart_tx.stop_idx ),
    .Y(_0350_));
 sky130_fd_sc_hd__o21ba_2 _0776_ (.A1(_0347_),
    .A2(_0350_),
    .B1_N(_0349_),
    .X(_0351_));
 sky130_fd_sc_hd__and3b_2 _0777_ (.A_N(_0229_),
    .B(_0238_),
    .C(eco_net_nor_35),
    .X(_0352_));
 sky130_fd_sc_hd__and4b_2 _0778_ (.A_N(_0229_),
    .B(_0238_),
    .C(eco_net_nor_35),
    .D(_0216_),
    .X(_0353_));
 sky130_fd_sc_hd__a211o_2 _0779_ (.A1(net193),
    .A2(eco_net_nor_35),
    .B1(_0351_),
    .C1(_0353_),
    .X(_0009_));
 sky130_fd_sc_hd__and2_2 _0780_ (.A(\u_apb_uart_core.u_uart_tx.state[3] ),
    .B(net24),
    .X(_0354_));
 sky130_fd_sc_hd__nand2_2 _0781_ (.A(\u_apb_uart_core.u_uart_tx.state[3] ),
    .B(net24),
    .Y(_0355_));
 sky130_fd_sc_hd__o21a_2 _0782_ (.A1(\u_apb_uart_core.u_cts_sync.sync_ff ),
    .A2(net12),
    .B1(_0354_),
    .X(_0356_));
 sky130_fd_sc_hd__o21ai_2 _0783_ (.A1(\u_apb_uart_core.u_cts_sync.sync_ff ),
    .A2(net12),
    .B1(_0354_),
    .Y(_0357_));
 sky130_fd_sc_hd__or3_2 _0784_ (.A(\u_apb_uart_core.tx_dis ),
    .B(_0255_),
    .C(_0268_),
    .X(_0358_));
 sky130_fd_sc_hd__inv_2 _0785_ (.A(_0358_),
    .Y(_0359_));
 sky130_fd_sc_hd__nand2_2 _0786_ (.A(_0357_),
    .B(_0358_),
    .Y(_0008_));
 sky130_fd_sc_hd__or3b_2 _0787_ (.A(eco_net_nor_35),
    .B(net18),
    .C_N(\u_apb_uart_core.u_uart_tx.state[2] ),
    .X(_0360_));
 sky130_fd_sc_hd__o31ai_2 _0788_ (.A1(\u_apb_uart_core.u_cts_sync.sync_ff ),
    .A2(net12),
    .A3(_0355_),
    .B1(_0360_),
    .Y(_0007_));
 sky130_fd_sc_hd__and3_2 _0789_ (.A(net193),
    .B(net24),
    .C(_0347_),
    .X(_0361_));
 sky130_fd_sc_hd__a21o_2 _0790_ (.A1(net230),
    .A2(_0352_),
    .B1(_0361_),
    .X(_0006_));
 sky130_fd_sc_hd__and3b_2 _0791_ (.A_N(_0350_),
    .B(eco_net_nor_35),
    .C(\u_apb_uart_core.u_uart_tx.state[4] ),
    .X(_0362_));
 sky130_fd_sc_hd__a211o_2 _0792_ (.A1(\u_apb_uart_core.tx_done ),
    .A2(_0358_),
    .B1(_0362_),
    .C1(net18),
    .X(_0005_));
 sky130_fd_sc_hd__nor2_2 _0793_ (.A(net43),
    .B(net17),
    .Y(_0363_));
 sky130_fd_sc_hd__and2_2 _0794_ (.A(net11),
    .B(_0363_),
    .X(_0364_));
 sky130_fd_sc_hd__nand2_2 _0795_ (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .B(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ),
    .Y(_0365_));
 sky130_fd_sc_hd__and3_2 _0796_ (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .B(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ),
    .C(\u_apb_uart_core.u_uart_rx.tick_cnt[2] ),
    .X(_0366_));
 sky130_fd_sc_hd__inv_2 _0797_ (.A(_0366_),
    .Y(_0367_));
 sky130_fd_sc_hd__nand2_2 _0798_ (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[3] ),
    .B(_0366_),
    .Y(_0368_));
 sky130_fd_sc_hd__o2111a_2 _0799_ (.A1(_0219_),
    .A2(\u_apb_uart_core.u_uart_rx.stop_idx ),
    .B1(_0366_),
    .C1(_0213_),
    .D1(\u_apb_uart_core.u_uart_rx.state[1] ),
    .X(_0369_));
 sky130_fd_sc_hd__inv_2 _0800_ (.A(_0369_),
    .Y(_0370_));
 sky130_fd_sc_hd__and4bb_2 _0801_ (.A_N(net43),
    .B_N(net11),
    .C(_0368_),
    .D(_0370_),
    .X(_0371_));
 sky130_fd_sc_hd__o21a_2 _0802_ (.A1(_0364_),
    .A2(_0371_),
    .B1(\u_apb_uart_core.u_uart_rx.state[4] ),
    .X(_0372_));
 sky130_fd_sc_hd__xor2_2 _0803_ (.A(net41),
    .B(_0233_),
    .X(_0373_));
 sky130_fd_sc_hd__xnor2_2 _0804_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(net42),
    .Y(_0374_));
 sky130_fd_sc_hd__or3b_2 _0805_ (.A(_0231_),
    .B(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .C_N(\u_apb_uart_core.u_uart_rx.bit_idx[3] ),
    .X(_0375_));
 sky130_fd_sc_hd__or3_2 _0806_ (.A(_0223_),
    .B(\u_apb_uart_core.u_uart_rx.bit_idx[3] ),
    .C(_0230_),
    .X(_0376_));
 sky130_fd_sc_hd__a211o_2 _0807_ (.A1(_0375_),
    .A2(_0376_),
    .B1(_0373_),
    .C1(_0374_),
    .X(_0377_));
 sky130_fd_sc_hd__or3b_2 _0808_ (.A(net43),
    .B(_0377_),
    .C_N(\u_apb_uart_core.u_uart_rx.state[2] ),
    .X(_0378_));
 sky130_fd_sc_hd__inv_2 _0809_ (.A(_0378_),
    .Y(_0379_));
 sky130_fd_sc_hd__nor2_2 _0810_ (.A(eco_net_load_7),
    .B(_0368_),
    .Y(_0380_));
 sky130_fd_sc_hd__a31o_2 _0811_ (.A1(net230),
    .A2(_0379_),
    .A3(_0380_),
    .B1(_0372_),
    .X(_0004_));
 sky130_fd_sc_hd__o21a_2 _0812_ (.A1(eco_net_load_7),
    .A2(_0370_),
    .B1(_0363_),
    .X(_0381_));
 sky130_fd_sc_hd__nand2_2 _0813_ (.A(net40),
    .B(_0246_),
    .Y(_0382_));
 sky130_fd_sc_hd__a21o_2 _0814_ (.A1(_0368_),
    .A2(_0382_),
    .B1(eco_net_load_7),
    .X(_0383_));
 sky130_fd_sc_hd__and3_2 _0815_ (.A(\u_apb_uart_core.u_uart_rx.state[3] ),
    .B(_0381_),
    .C(_0383_),
    .X(_0384_));
 sky130_fd_sc_hd__nand2b_2 _0816_ (.A_N(\u_apb_uart_core.u_rx_sync.sync_ff ),
    .B(\u_apb_uart_core.u_uart_rx.rx_prev ),
    .Y(_0385_));
 sky130_fd_sc_hd__nor3_2 _0817_ (.A(eco_net_load_27),
    .B(eco_net_load_11),
    .C(_0385_),
    .Y(_0386_));
 sky130_fd_sc_hd__a31o_2 _0818_ (.A1(\u_apb_uart_core.u_uart_rx.state[0] ),
    .A2(eco_net_nor_34),
    .A3(_0386_),
    .B1(_0384_),
    .X(_0003_));
 sky130_fd_sc_hd__o21a_2 _0819_ (.A1(_0364_),
    .A2(_0371_),
    .B1(\u_apb_uart_core.u_uart_rx.state[2] ),
    .X(_0387_));
 sky130_fd_sc_hd__a21o_2 _0820_ (.A1(\u_apb_uart_core.u_uart_rx.state[2] ),
    .A2(_0377_),
    .B1(\u_apb_uart_core.u_uart_rx.state[3] ),
    .X(_0388_));
 sky130_fd_sc_hd__a31o_2 _0821_ (.A1(_0363_),
    .A2(_0380_),
    .A3(_0388_),
    .B1(_0387_),
    .X(_0002_));
 sky130_fd_sc_hd__a32o_2 _0822_ (.A1(_0216_),
    .A2(_0379_),
    .A3(_0380_),
    .B1(_0381_),
    .B2(\u_apb_uart_core.u_uart_rx.state[1] ),
    .X(_0389_));
 sky130_fd_sc_hd__a31o_2 _0823_ (.A1(net250),
    .A2(_0363_),
    .A3(_0380_),
    .B1(_0389_),
    .X(_0001_));
 sky130_fd_sc_hd__and2_2 _0824_ (.A(\u_apb_uart_core.u_uart_rx.state[0] ),
    .B(_0385_),
    .X(_0390_));
 sky130_fd_sc_hd__nand2_2 _0825_ (.A(net205),
    .B(_0364_),
    .Y(_0391_));
 sky130_fd_sc_hd__nor2_2 _0826_ (.A(eco_net_load_27),
    .B(_0382_),
    .Y(_0392_));
 sky130_fd_sc_hd__a21oi_2 _0827_ (.A1(\u_apb_uart_core.u_uart_rx.state[3] ),
    .A2(_0392_),
    .B1(_0390_),
    .Y(_0393_));
 sky130_fd_sc_hd__o211ai_2 _0828_ (.A1(net11),
    .A2(_0393_),
    .B1(_0391_),
    .C1(_0381_),
    .Y(_0000_));
 sky130_fd_sc_hd__or3_2 _0829_ (.A(\u_apb_uart_core.rx_done ),
    .B(net43),
    .C(\u_apb_uart_core.u_uart_rx.reset_guard ),
    .X(\u_apb_uart_core.rts_n ));
 sky130_fd_sc_hd__nand2b_2 _0830_ (.A_N(\u_spi2apb.sclk_prev ),
    .B(\u_spi2apb.u_sclk_sync.sync_ff ),
    .Y(_0394_));
 sky130_fd_sc_hd__a21o_2 _0831_ (.A1(\u_spi2apb.bit_count[5] ),
    .A2(\u_spi2apb.bit_count[4] ),
    .B1(_0394_),
    .X(_0395_));
 sky130_fd_sc_hd__a31o_2 _0832_ (.A1(\u_spi2apb.bit_count[5] ),
    .A2(\u_spi2apb.bit_count[3] ),
    .A3(\u_spi2apb.bit_count[4] ),
    .B1(_0394_),
    .X(_0396_));
 sky130_fd_sc_hd__nor2_4 _0833_ (.A(\u_spi2apb.u_cs_sync.sync_ff ),
    .B(_0396_),
    .Y(_0397_));
 sky130_fd_sc_hd__and2_2 _0834_ (.A(\u_spi2apb.bit_count[1] ),
    .B(\u_spi2apb.bit_count[0] ),
    .X(_0398_));
 sky130_fd_sc_hd__and3_2 _0835_ (.A(\u_spi2apb.bit_count[1] ),
    .B(\u_spi2apb.bit_count[0] ),
    .C(\u_spi2apb.bit_count[2] ),
    .X(_0399_));
 sky130_fd_sc_hd__nand2_2 _0836_ (.A(\u_spi2apb.bit_count[2] ),
    .B(_0398_),
    .Y(_0400_));
 sky130_fd_sc_hd__and4b_2 _0837_ (.A_N(\u_spi2apb.bit_count[4] ),
    .B(_0222_),
    .C(pwrite),
    .D(\u_spi2apb.bit_count[5] ),
    .X(_0401_));
 sky130_fd_sc_hd__and4_2 _0838_ (.A(\u_spi2apb.bit_count[3] ),
    .B(_0397_),
    .C(_0399_),
    .D(_0401_),
    .X(_0402_));
 sky130_fd_sc_hd__inv_2 _0839_ (.A(net19),
    .Y(_0403_));
 sky130_fd_sc_hd__or3_2 _0840_ (.A(\u_spi2apb.cmd[4] ),
    .B(\u_spi2apb.cmd[5] ),
    .C(\u_spi2apb.cmd[6] ),
    .X(_0404_));
 sky130_fd_sc_hd__nor2_2 _0841_ (.A(\u_spi2apb.bit_count[5] ),
    .B(\u_spi2apb.bit_count[4] ),
    .Y(_0405_));
 sky130_fd_sc_hd__or3b_2 _0842_ (.A(\u_spi2apb.bit_count[3] ),
    .B(_0394_),
    .C_N(_0405_),
    .X(_0406_));
 sky130_fd_sc_hd__nor2_2 _0843_ (.A(_0400_),
    .B(eco_net_load_18),
    .Y(_0407_));
 sky130_fd_sc_hd__nand2_2 _0844_ (.A(net37),
    .B(eco_net_nor_36),
    .Y(_0408_));
 sky130_fd_sc_hd__o31ai_2 _0845_ (.A1(net104),
    .A2(_0404_),
    .A3(_0408_),
    .B1(_0403_),
    .Y(_0033_));
 sky130_fd_sc_hd__nor2_4 _0846_ (.A(\u_apb_uart_core.u_uart_rx.state[0] ),
    .B(eco_net_load_11),
    .Y(_0409_));
 sky130_fd_sc_hd__nand2_2 _0847_ (.A(_0218_),
    .B(net22),
    .Y(_0410_));
 sky130_fd_sc_hd__and4b_2 _0848_ (.A_N(eco_net_load_27),
    .B(eco_net_nor_34),
    .C(_0369_),
    .D(_0409_),
    .X(_0032_));
 sky130_fd_sc_hd__and2_2 _0849_ (.A(net14),
    .B(_0344_),
    .X(_0411_));
 sky130_fd_sc_hd__and2b_2 _0850_ (.A_N(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .B(eco_net_load_6),
    .X(_0016_));
 sky130_fd_sc_hd__a21boi_2 _0851_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .A2(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .B1_N(eco_net_load_6),
    .Y(_0412_));
 sky130_fd_sc_hd__o21a_2 _0852_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .A2(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .B1(_0412_),
    .X(_0019_));
 sky130_fd_sc_hd__and3_2 _0853_ (.A(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .B(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .C(\u_apb_uart_core.u_baud_gen.cnt[2] ),
    .X(_0413_));
 sky130_fd_sc_hd__a21o_2 _0854_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[0] ),
    .A2(\u_apb_uart_core.u_baud_gen.cnt[1] ),
    .B1(\u_apb_uart_core.u_baud_gen.cnt[2] ),
    .X(_0414_));
 sky130_fd_sc_hd__and3b_2 _0855_ (.A_N(_0413_),
    .B(_0414_),
    .C(net9),
    .X(_0020_));
 sky130_fd_sc_hd__and2_2 _0856_ (.A(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .B(_0413_),
    .X(_0415_));
 sky130_fd_sc_hd__or2_2 _0857_ (.A(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .B(_0413_),
    .X(_0416_));
 sky130_fd_sc_hd__and3b_2 _0858_ (.A_N(_0415_),
    .B(_0416_),
    .C(eco_net_load_6),
    .X(_0021_));
 sky130_fd_sc_hd__o21a_2 _0859_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[4] ),
    .A2(_0415_),
    .B1(eco_net_load_6),
    .X(_0417_));
 sky130_fd_sc_hd__a21boi_2 _0860_ (.A1(net197),
    .A2(_0415_),
    .B1_N(_0417_),
    .Y(_0022_));
 sky130_fd_sc_hd__and3_2 _0861_ (.A(\u_apb_uart_core.u_baud_gen.cnt[4] ),
    .B(\u_apb_uart_core.u_baud_gen.cnt[5] ),
    .C(_0415_),
    .X(_0418_));
 sky130_fd_sc_hd__a31o_2 _0862_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[3] ),
    .A2(\u_apb_uart_core.u_baud_gen.cnt[4] ),
    .A3(_0413_),
    .B1(\u_apb_uart_core.u_baud_gen.cnt[5] ),
    .X(_0419_));
 sky130_fd_sc_hd__and3b_2 _0863_ (.A_N(_0418_),
    .B(_0419_),
    .C(eco_net_load_6),
    .X(_0023_));
 sky130_fd_sc_hd__and2_2 _0864_ (.A(\u_apb_uart_core.u_baud_gen.cnt[6] ),
    .B(_0418_),
    .X(_0420_));
 sky130_fd_sc_hd__or2_2 _0865_ (.A(\u_apb_uart_core.u_baud_gen.cnt[6] ),
    .B(_0418_),
    .X(_0421_));
 sky130_fd_sc_hd__and3b_2 _0866_ (.A_N(_0420_),
    .B(_0421_),
    .C(net9),
    .X(_0024_));
 sky130_fd_sc_hd__o21a_2 _0867_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[7] ),
    .A2(_0420_),
    .B1(net9),
    .X(_0422_));
 sky130_fd_sc_hd__a21boi_2 _0868_ (.A1(net200),
    .A2(_0420_),
    .B1_N(_0422_),
    .Y(_0025_));
 sky130_fd_sc_hd__and3_2 _0869_ (.A(\u_apb_uart_core.u_baud_gen.cnt[7] ),
    .B(\u_apb_uart_core.u_baud_gen.cnt[8] ),
    .C(_0420_),
    .X(_0423_));
 sky130_fd_sc_hd__a31o_2 _0870_ (.A1(\u_apb_uart_core.u_baud_gen.cnt[6] ),
    .A2(\u_apb_uart_core.u_baud_gen.cnt[7] ),
    .A3(_0418_),
    .B1(\u_apb_uart_core.u_baud_gen.cnt[8] ),
    .X(_0424_));
 sky130_fd_sc_hd__and3b_2 _0871_ (.A_N(_0423_),
    .B(_0424_),
    .C(net9),
    .X(_0026_));
 sky130_fd_sc_hd__and2_2 _0872_ (.A(\u_apb_uart_core.u_baud_gen.cnt[9] ),
    .B(_0423_),
    .X(_0425_));
 sky130_fd_sc_hd__or2_2 _0873_ (.A(\u_apb_uart_core.u_baud_gen.cnt[9] ),
    .B(_0423_),
    .X(_0426_));
 sky130_fd_sc_hd__and3b_2 _0874_ (.A_N(_0425_),
    .B(_0426_),
    .C(net9),
    .X(_0027_));
 sky130_fd_sc_hd__nand2_2 _0875_ (.A(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .B(_0425_),
    .Y(_0427_));
 sky130_fd_sc_hd__or2_2 _0876_ (.A(\u_apb_uart_core.u_baud_gen.cnt[10] ),
    .B(_0425_),
    .X(_0428_));
 sky130_fd_sc_hd__and3_2 _0877_ (.A(net10),
    .B(_0427_),
    .C(_0428_),
    .X(_0017_));
 sky130_fd_sc_hd__xnor2_2 _0878_ (.A(\u_apb_uart_core.u_baud_gen.cnt[11] ),
    .B(_0427_),
    .Y(_0429_));
 sky130_fd_sc_hd__and3_2 _0879_ (.A(eco_net_load_8),
    .B(_0344_),
    .C(_0429_),
    .X(_0018_));
 sky130_fd_sc_hd__o31a_2 _0880_ (.A1(\u_apb_uart_core.parity_err ),
    .A2(\u_apb_uart_core.u_apb_regs.frame_err ),
    .A3(\u_apb_uart_core.u_apb_regs.overrun ),
    .B1(\u_apb_uart_core.u_apb_regs.ier[2] ),
    .X(_0430_));
 sky130_fd_sc_hd__a221o_2 _0881_ (.A1(\u_apb_uart_core.tx_done ),
    .A2(\u_apb_uart_core.u_apb_regs.ier[0] ),
    .B1(\u_apb_uart_core.u_apb_regs.ier[1] ),
    .B2(\u_apb_uart_core.rx_done ),
    .C1(_0430_),
    .X(_0431_));
 sky130_fd_sc_hd__and2_2 _0882_ (.A(net23),
    .B(_0431_),
    .X(_0012_));
 sky130_fd_sc_hd__nor2_2 _0883_ (.A(pwrite),
    .B(_0224_),
    .Y(_0432_));
 sky130_fd_sc_hd__nand2_2 _0884_ (.A(_0262_),
    .B(net31),
    .Y(_0433_));
 sky130_fd_sc_hd__a21o_2 _0885_ (.A1(\u_apb_uart_core.rx_valid ),
    .A2(\u_apb_uart_core.rx_done ),
    .B1(\u_apb_uart_core.u_apb_regs.overrun ),
    .X(_0434_));
 sky130_fd_sc_hd__nand2_2 _0886_ (.A(\u_apb_uart_core.rx_done ),
    .B(_0433_),
    .Y(_0435_));
 sky130_fd_sc_hd__and3_2 _0887_ (.A(net25),
    .B(_0433_),
    .C(_0434_),
    .X(_0013_));
 sky130_fd_sc_hd__and2_2 _0888_ (.A(\u_apb_uart_core.rx_valid ),
    .B(_0435_),
    .X(_0436_));
 sky130_fd_sc_hd__nand2_2 _0889_ (.A(\u_apb_uart_core.rx_valid ),
    .B(_0435_),
    .Y(_0437_));
 sky130_fd_sc_hd__a21o_2 _0890_ (.A1(\u_apb_uart_core.u_apb_regs.frame_err ),
    .A2(_0433_),
    .B1(_0436_),
    .X(_0438_));
 sky130_fd_sc_hd__o211a_2 _0891_ (.A1(net179),
    .A2(_0437_),
    .B1(_0438_),
    .C1(net21),
    .X(_0011_));
 sky130_fd_sc_hd__a21o_2 _0892_ (.A1(\u_apb_uart_core.parity_err ),
    .A2(_0433_),
    .B1(_0436_),
    .X(_0439_));
 sky130_fd_sc_hd__o211a_2 _0893_ (.A1(net136),
    .A2(_0437_),
    .B1(_0439_),
    .C1(net22),
    .X(_0014_));
 sky130_fd_sc_hd__a21oi_2 _0894_ (.A1(_0214_),
    .A2(_0435_),
    .B1(eco_net_load_11),
    .Y(_0015_));
 sky130_fd_sc_hd__o21bai_2 _0895_ (.A1(\u_spi2apb.apb_state[1] ),
    .A2(\u_spi2apb.request ),
    .B1_N(\u_spi2apb.apb_state[0] ),
    .Y(_0440_));
 sky130_fd_sc_hd__nor2_2 _0896_ (.A(_0212_),
    .B(_0260_),
    .Y(_0441_));
 sky130_fd_sc_hd__a22o_2 _0897_ (.A1(\u_apb_uart_core.div_int[0] ),
    .A2(net36),
    .B1(_0441_),
    .B2(\u_apb_uart_core.u_apb_regs.ier[0] ),
    .X(_0442_));
 sky130_fd_sc_hd__a22o_2 _0898_ (.A1(\u_apb_uart_core.data_bits[0] ),
    .A2(_0250_),
    .B1(eco_net_load_1),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[0] ),
    .X(_0443_));
 sky130_fd_sc_hd__a22o_2 _0899_ (.A1(\u_apb_uart_core.tx_data[0] ),
    .A2(_0253_),
    .B1(eco_net_nor_32),
    .B2(\u_apb_uart_core.tx_done ),
    .X(_0444_));
 sky130_fd_sc_hd__or3_2 _0900_ (.A(_0442_),
    .B(_0443_),
    .C(_0444_),
    .X(_0445_));
 sky130_fd_sc_hd__a22o_2 _0901_ (.A1(net147),
    .A2(net33),
    .B1(_0445_),
    .B2(net31),
    .X(_0034_));
 sky130_fd_sc_hd__a22o_2 _0902_ (.A1(\u_apb_uart_core.div_int[1] ),
    .A2(net36),
    .B1(_0441_),
    .B2(\u_apb_uart_core.u_apb_regs.ier[1] ),
    .X(_0446_));
 sky130_fd_sc_hd__a22o_2 _0903_ (.A1(\u_apb_uart_core.rx_done ),
    .A2(eco_net_nor_32),
    .B1(eco_net_load_1),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[1] ),
    .X(_0447_));
 sky130_fd_sc_hd__a22o_2 _0904_ (.A1(\u_apb_uart_core.data_bits[1] ),
    .A2(_0250_),
    .B1(_0253_),
    .B2(\u_apb_uart_core.tx_data[1] ),
    .X(_0448_));
 sky130_fd_sc_hd__or3_2 _0905_ (.A(_0446_),
    .B(_0447_),
    .C(_0448_),
    .X(_0449_));
 sky130_fd_sc_hd__a22o_2 _0906_ (.A1(net144),
    .A2(net33),
    .B1(_0449_),
    .B2(net31),
    .X(_0035_));
 sky130_fd_sc_hd__a22o_2 _0907_ (.A1(\u_apb_uart_core.stop_bits ),
    .A2(_0250_),
    .B1(eco_net_nor_32),
    .B2(\u_apb_uart_core.parity_err ),
    .X(_0450_));
 sky130_fd_sc_hd__a22o_2 _0908_ (.A1(\u_apb_uart_core.div_int[2] ),
    .A2(eco_net_load_21),
    .B1(_0441_),
    .B2(\u_apb_uart_core.u_apb_regs.ier[2] ),
    .X(_0451_));
 sky130_fd_sc_hd__a22o_2 _0909_ (.A1(\u_apb_uart_core.tx_data[2] ),
    .A2(_0253_),
    .B1(_0262_),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[2] ),
    .X(_0452_));
 sky130_fd_sc_hd__or3_2 _0910_ (.A(_0450_),
    .B(_0451_),
    .C(_0452_),
    .X(_0453_));
 sky130_fd_sc_hd__a22o_2 _0911_ (.A1(net153),
    .A2(net34),
    .B1(_0453_),
    .B2(net31),
    .X(_0036_));
 sky130_fd_sc_hd__a22o_2 _0912_ (.A1(\u_apb_uart_core.div_int[3] ),
    .A2(net36),
    .B1(_0250_),
    .B2(\u_apb_uart_core.parity_en ),
    .X(_0454_));
 sky130_fd_sc_hd__a22o_2 _0913_ (.A1(_0249_),
    .A2(eco_net_nor_32),
    .B1(_0262_),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[3] ),
    .X(_0455_));
 sky130_fd_sc_hd__a211o_2 _0914_ (.A1(\u_apb_uart_core.tx_data[3] ),
    .A2(_0253_),
    .B1(_0454_),
    .C1(_0455_),
    .X(_0456_));
 sky130_fd_sc_hd__a22o_2 _0915_ (.A1(net149),
    .A2(net34),
    .B1(_0456_),
    .B2(net31),
    .X(_0037_));
 sky130_fd_sc_hd__a22o_2 _0916_ (.A1(\u_apb_uart_core.parity_type ),
    .A2(_0250_),
    .B1(_0253_),
    .B2(\u_apb_uart_core.tx_data[4] ),
    .X(_0457_));
 sky130_fd_sc_hd__a22o_2 _0917_ (.A1(\u_apb_uart_core.div_int[4] ),
    .A2(eco_net_load_21),
    .B1(eco_net_load_1),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[4] ),
    .X(_0458_));
 sky130_fd_sc_hd__a211o_2 _0918_ (.A1(net271),
    .A2(eco_net_nor_32),
    .B1(_0457_),
    .C1(_0458_),
    .X(_0459_));
 sky130_fd_sc_hd__a22o_2 _0919_ (.A1(net164),
    .A2(net34),
    .B1(_0459_),
    .B2(net31),
    .X(_0038_));
 sky130_fd_sc_hd__a22o_2 _0920_ (.A1(\u_apb_uart_core.tx_dis ),
    .A2(_0250_),
    .B1(_0253_),
    .B2(\u_apb_uart_core.tx_data[5] ),
    .X(_0460_));
 sky130_fd_sc_hd__a22o_2 _0921_ (.A1(\u_apb_uart_core.div_int[5] ),
    .A2(eco_net_load_21),
    .B1(eco_net_load_1),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[5] ),
    .X(_0461_));
 sky130_fd_sc_hd__a211o_2 _0922_ (.A1(\u_apb_uart_core.rx_dis ),
    .A2(eco_net_nor_32),
    .B1(_0460_),
    .C1(_0461_),
    .X(_0462_));
 sky130_fd_sc_hd__a22o_2 _0923_ (.A1(net145),
    .A2(net34),
    .B1(_0462_),
    .B2(net31),
    .X(_0039_));
 sky130_fd_sc_hd__a22o_2 _0924_ (.A1(net43),
    .A2(_0250_),
    .B1(eco_net_load_1),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[6] ),
    .X(_0463_));
 sky130_fd_sc_hd__a221o_2 _0925_ (.A1(\u_apb_uart_core.div_int[6] ),
    .A2(eco_net_load_21),
    .B1(eco_net_nor_32),
    .B2(\u_apb_uart_core.u_apb_regs.frame_err ),
    .C1(_0463_),
    .X(_0464_));
 sky130_fd_sc_hd__a21o_2 _0926_ (.A1(\u_apb_uart_core.tx_data[6] ),
    .A2(_0253_),
    .B1(_0464_),
    .X(_0465_));
 sky130_fd_sc_hd__a22o_2 _0927_ (.A1(net150),
    .A2(net34),
    .B1(_0465_),
    .B2(net31),
    .X(_0040_));
 sky130_fd_sc_hd__a22o_2 _0928_ (.A1(\u_apb_uart_core.div_int[7] ),
    .A2(eco_net_load_21),
    .B1(eco_net_nor_32),
    .B2(\u_apb_uart_core.u_apb_regs.overrun ),
    .X(_0466_));
 sky130_fd_sc_hd__a22o_2 _0929_ (.A1(\u_apb_uart_core.tx_data[7] ),
    .A2(_0253_),
    .B1(_0262_),
    .B2(\u_apb_uart_core.u_apb_regs.rxdata[7] ),
    .X(_0467_));
 sky130_fd_sc_hd__or2_2 _0930_ (.A(_0466_),
    .B(_0467_),
    .X(_0468_));
 sky130_fd_sc_hd__a22o_2 _0931_ (.A1(net132),
    .A2(net34),
    .B1(_0468_),
    .B2(net31),
    .X(_0041_));
 sky130_fd_sc_hd__and2_2 _0932_ (.A(_0241_),
    .B(_0432_),
    .X(_0469_));
 sky130_fd_sc_hd__a22o_2 _0933_ (.A1(net151),
    .A2(net33),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_int[8] ),
    .X(_0042_));
 sky130_fd_sc_hd__a22o_2 _0934_ (.A1(\u_spi2apb.read_data[9] ),
    .A2(eco_net_load_19),
    .B1(_0469_),
    .B2(net137),
    .X(_0043_));
 sky130_fd_sc_hd__a22o_2 _0935_ (.A1(net156),
    .A2(eco_net_load_19),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_int[10] ),
    .X(_0044_));
 sky130_fd_sc_hd__a22o_2 _0936_ (.A1(net167),
    .A2(eco_net_load_19),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_int[11] ),
    .X(_0045_));
 sky130_fd_sc_hd__a22o_2 _0937_ (.A1(net208),
    .A2(eco_net_load_19),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_frac[0] ),
    .X(_0046_));
 sky130_fd_sc_hd__a22o_2 _0938_ (.A1(net182),
    .A2(net33),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_frac[1] ),
    .X(_0047_));
 sky130_fd_sc_hd__a22o_2 _0939_ (.A1(net165),
    .A2(net33),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_frac[2] ),
    .X(_0048_));
 sky130_fd_sc_hd__a22o_2 _0940_ (.A1(net133),
    .A2(eco_net_load_19),
    .B1(_0469_),
    .B2(\u_apb_uart_core.div_frac[3] ),
    .X(_0049_));
 sky130_fd_sc_hd__and3b_2 _0941_ (.A_N(net32),
    .B(net38),
    .C(\u_spi2apb.u_mosi_sync.sync_ff ),
    .X(_0470_));
 sky130_fd_sc_hd__a22o_2 _0942_ (.A1(net267),
    .A2(_0408_),
    .B1(_0470_),
    .B2(_0399_),
    .X(_0050_));
 sky130_fd_sc_hd__or3b_2 _0943_ (.A(_0406_),
    .B(\u_spi2apb.u_cs_sync.sync_ff ),
    .C_N(\u_spi2apb.cmd[1] ),
    .X(_0471_));
 sky130_fd_sc_hd__mux2_1 _0944_ (.A0(net125),
    .A1(\paddr[3] ),
    .S(_0408_),
    .X(_0051_));
 sky130_fd_sc_hd__and2_2 _0945_ (.A(net37),
    .B(\u_spi2apb.cmd[2] ),
    .X(_0472_));
 sky130_fd_sc_hd__mux2_1 _0946_ (.A0(net114),
    .A1(\paddr[4] ),
    .S(_0408_),
    .X(_0052_));
 sky130_fd_sc_hd__and2_2 _0947_ (.A(net37),
    .B(\u_spi2apb.cmd[3] ),
    .X(_0473_));
 sky130_fd_sc_hd__mux2_1 _0948_ (.A0(net120),
    .A1(\paddr[5] ),
    .S(_0408_),
    .X(_0053_));
 sky130_fd_sc_hd__nor2_2 _0949_ (.A(_0254_),
    .B(_0268_),
    .Y(_0474_));
 sky130_fd_sc_hd__nor2_4 _0950_ (.A(net18),
    .B(eco_net_nor_37),
    .Y(_0475_));
 sky130_fd_sc_hd__a22o_2 _0951_ (.A1(\pwdata[0] ),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(net262),
    .X(_0054_));
 sky130_fd_sc_hd__a22o_2 _0952_ (.A1(net218),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(\u_apb_uart_core.tx_data[1] ),
    .X(_0055_));
 sky130_fd_sc_hd__a22o_2 _0953_ (.A1(net238),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(\u_apb_uart_core.tx_data[2] ),
    .X(_0056_));
 sky130_fd_sc_hd__a22o_2 _0954_ (.A1(net231),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(\u_apb_uart_core.tx_data[3] ),
    .X(_0057_));
 sky130_fd_sc_hd__a22o_2 _0955_ (.A1(net226),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(\u_apb_uart_core.tx_data[4] ),
    .X(_0058_));
 sky130_fd_sc_hd__a22o_2 _0956_ (.A1(net214),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(\u_apb_uart_core.tx_data[5] ),
    .X(_0059_));
 sky130_fd_sc_hd__a22o_2 _0957_ (.A1(\pwdata[6] ),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(net243),
    .X(_0060_));
 sky130_fd_sc_hd__a22o_2 _0958_ (.A1(\pwdata[7] ),
    .A2(eco_net_nor_37),
    .B1(_0475_),
    .B2(net170),
    .X(_0061_));
 sky130_fd_sc_hd__nor2_2 _0959_ (.A(_0251_),
    .B(_0268_),
    .Y(_0476_));
 sky130_fd_sc_hd__nor2_2 _0960_ (.A(net17),
    .B(_0476_),
    .Y(_0477_));
 sky130_fd_sc_hd__a22o_2 _0961_ (.A1(net216),
    .A2(_0476_),
    .B1(_0477_),
    .B2(\u_apb_uart_core.data_bits[0] ),
    .X(_0062_));
 sky130_fd_sc_hd__a22o_2 _0962_ (.A1(net218),
    .A2(_0476_),
    .B1(_0477_),
    .B2(\u_apb_uart_core.data_bits[1] ),
    .X(_0063_));
 sky130_fd_sc_hd__a22o_2 _0963_ (.A1(\pwdata[2] ),
    .A2(_0476_),
    .B1(_0477_),
    .B2(net220),
    .X(_0064_));
 sky130_fd_sc_hd__a22o_2 _0964_ (.A1(net231),
    .A2(_0476_),
    .B1(_0477_),
    .B2(net230),
    .X(_0065_));
 sky130_fd_sc_hd__a22o_2 _0965_ (.A1(net226),
    .A2(_0476_),
    .B1(_0477_),
    .B2(\u_apb_uart_core.parity_type ),
    .X(_0066_));
 sky130_fd_sc_hd__a22o_2 _0966_ (.A1(\pwdata[5] ),
    .A2(_0476_),
    .B1(_0477_),
    .B2(net211),
    .X(_0067_));
 sky130_fd_sc_hd__a22o_2 _0967_ (.A1(\pwdata[6] ),
    .A2(_0476_),
    .B1(_0477_),
    .B2(net203),
    .X(_0068_));
 sky130_fd_sc_hd__o22a_2 _0968_ (.A1(net216),
    .A2(_0270_),
    .B1(_0272_),
    .B2(\u_apb_uart_core.div_int[0] ),
    .X(_0069_));
 sky130_fd_sc_hd__a22o_2 _0969_ (.A1(net218),
    .A2(net15),
    .B1(net14),
    .B2(net253),
    .X(_0070_));
 sky130_fd_sc_hd__o22a_2 _0970_ (.A1(net238),
    .A2(_0270_),
    .B1(_0272_),
    .B2(net248),
    .X(_0071_));
 sky130_fd_sc_hd__o22a_2 _0971_ (.A1(net231),
    .A2(_0270_),
    .B1(_0272_),
    .B2(net251),
    .X(_0072_));
 sky130_fd_sc_hd__a22o_2 _0972_ (.A1(net270),
    .A2(eco_net_load_9),
    .B1(eco_net_load_8),
    .B2(\u_apb_uart_core.div_int[4] ),
    .X(_0073_));
 sky130_fd_sc_hd__a22o_2 _0973_ (.A1(net214),
    .A2(eco_net_load_9),
    .B1(eco_net_load_8),
    .B2(net256),
    .X(_0074_));
 sky130_fd_sc_hd__a22o_2 _0974_ (.A1(net260),
    .A2(eco_net_load_9),
    .B1(eco_net_load_8),
    .B2(\u_apb_uart_core.div_int[6] ),
    .X(_0075_));
 sky130_fd_sc_hd__a22o_2 _0975_ (.A1(net234),
    .A2(eco_net_load_9),
    .B1(eco_net_load_8),
    .B2(\u_apb_uart_core.div_int[7] ),
    .X(_0076_));
 sky130_fd_sc_hd__a22o_2 _0976_ (.A1(net222),
    .A2(net15),
    .B1(net14),
    .B2(\u_apb_uart_core.div_int[8] ),
    .X(_0077_));
 sky130_fd_sc_hd__a22o_2 _0977_ (.A1(net159),
    .A2(net15),
    .B1(net14),
    .B2(net137),
    .X(_0078_));
 sky130_fd_sc_hd__a22o_2 _0978_ (.A1(net108),
    .A2(net15),
    .B1(net14),
    .B2(\u_apb_uart_core.div_int[10] ),
    .X(_0079_));
 sky130_fd_sc_hd__a22o_2 _0979_ (.A1(net110),
    .A2(net15),
    .B1(eco_net_nor_33),
    .B2(\u_apb_uart_core.div_int[11] ),
    .X(_0080_));
 sky130_fd_sc_hd__o22a_2 _0980_ (.A1(net126),
    .A2(_0270_),
    .B1(_0272_),
    .B2(\u_apb_uart_core.div_frac[0] ),
    .X(_0081_));
 sky130_fd_sc_hd__a22o_2 _0981_ (.A1(net112),
    .A2(_0269_),
    .B1(eco_net_nor_33),
    .B2(\u_apb_uart_core.div_frac[1] ),
    .X(_0082_));
 sky130_fd_sc_hd__a22o_2 _0982_ (.A1(net123),
    .A2(_0269_),
    .B1(eco_net_nor_33),
    .B2(\u_apb_uart_core.div_frac[2] ),
    .X(_0083_));
 sky130_fd_sc_hd__o22a_2 _0983_ (.A1(net116),
    .A2(_0270_),
    .B1(_0272_),
    .B2(\u_apb_uart_core.div_frac[3] ),
    .X(_0084_));
 sky130_fd_sc_hd__and2b_2 _0984_ (.A_N(_0268_),
    .B(_0441_),
    .X(_0478_));
 sky130_fd_sc_hd__nor2_2 _0985_ (.A(eco_net_load_11),
    .B(_0478_),
    .Y(_0479_));
 sky130_fd_sc_hd__a22o_2 _0986_ (.A1(\pwdata[0] ),
    .A2(_0478_),
    .B1(_0479_),
    .B2(net175),
    .X(_0085_));
 sky130_fd_sc_hd__a22o_2 _0987_ (.A1(\pwdata[1] ),
    .A2(_0478_),
    .B1(_0479_),
    .B2(net185),
    .X(_0086_));
 sky130_fd_sc_hd__a22o_2 _0988_ (.A1(\pwdata[2] ),
    .A2(_0478_),
    .B1(_0479_),
    .B2(net191),
    .X(_0087_));
 sky130_fd_sc_hd__or2_2 _0989_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[0] ),
    .B(eco_net_load_2),
    .X(_0480_));
 sky130_fd_sc_hd__o211a_2 _0990_ (.A1(net178),
    .A2(eco_net_load_3),
    .B1(_0480_),
    .C1(eco_net_load_14),
    .X(_0088_));
 sky130_fd_sc_hd__or2_2 _0991_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[1] ),
    .B(eco_net_load_2),
    .X(_0481_));
 sky130_fd_sc_hd__o211a_2 _0992_ (.A1(net194),
    .A2(eco_net_load_3),
    .B1(_0481_),
    .C1(eco_net_load_13),
    .X(_0089_));
 sky130_fd_sc_hd__or2_2 _0993_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[2] ),
    .B(eco_net_load_2),
    .X(_0482_));
 sky130_fd_sc_hd__o211a_2 _0994_ (.A1(net177),
    .A2(eco_net_load_3),
    .B1(_0482_),
    .C1(eco_net_load_14),
    .X(_0090_));
 sky130_fd_sc_hd__or2_2 _0995_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[3] ),
    .B(_0436_),
    .X(_0483_));
 sky130_fd_sc_hd__o211a_2 _0996_ (.A1(net174),
    .A2(_0437_),
    .B1(_0483_),
    .C1(net25),
    .X(_0091_));
 sky130_fd_sc_hd__or2_2 _0997_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[4] ),
    .B(_0436_),
    .X(_0484_));
 sky130_fd_sc_hd__o211a_2 _0998_ (.A1(net190),
    .A2(eco_net_load_3),
    .B1(_0484_),
    .C1(net21),
    .X(_0092_));
 sky130_fd_sc_hd__or2_2 _0999_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[5] ),
    .B(_0436_),
    .X(_0485_));
 sky130_fd_sc_hd__o211a_2 _1000_ (.A1(net189),
    .A2(_0437_),
    .B1(_0485_),
    .C1(net21),
    .X(_0093_));
 sky130_fd_sc_hd__or2_2 _1001_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[6] ),
    .B(eco_net_load_2),
    .X(_0486_));
 sky130_fd_sc_hd__o211a_2 _1002_ (.A1(net181),
    .A2(eco_net_load_3),
    .B1(_0486_),
    .C1(net21),
    .X(_0094_));
 sky130_fd_sc_hd__or2_2 _1003_ (.A(\u_apb_uart_core.u_apb_regs.rxdata[7] ),
    .B(eco_net_load_2),
    .X(_0487_));
 sky130_fd_sc_hd__o211a_2 _1004_ (.A1(net184),
    .A2(_0437_),
    .B1(_0487_),
    .C1(net21),
    .X(_0095_));
 sky130_fd_sc_hd__xor2_2 _1005_ (.A(\u_apb_uart_core.u_baud_gen.acc[0] ),
    .B(\u_apb_uart_core.div_frac[0] ),
    .X(_0488_));
 sky130_fd_sc_hd__a22o_2 _1006_ (.A1(net266),
    .A2(net10),
    .B1(_0488_),
    .B2(net13),
    .X(_0096_));
 sky130_fd_sc_hd__a22oi_2 _1007_ (.A1(\u_apb_uart_core.u_baud_gen.acc[0] ),
    .A2(\u_apb_uart_core.div_frac[0] ),
    .B1(_0278_),
    .B2(_0279_),
    .Y(_0489_));
 sky130_fd_sc_hd__nor2_2 _1008_ (.A(_0280_),
    .B(_0489_),
    .Y(_0490_));
 sky130_fd_sc_hd__a22o_2 _1009_ (.A1(net225),
    .A2(net10),
    .B1(_0490_),
    .B2(net13),
    .X(_0097_));
 sky130_fd_sc_hd__xnor2_2 _1010_ (.A(_0276_),
    .B(_0281_),
    .Y(_0491_));
 sky130_fd_sc_hd__a22o_2 _1011_ (.A1(net202),
    .A2(net10),
    .B1(_0491_),
    .B2(net13),
    .X(_0098_));
 sky130_fd_sc_hd__xor2_2 _1012_ (.A(_0282_),
    .B(_0284_),
    .X(_0492_));
 sky130_fd_sc_hd__a22o_2 _1013_ (.A1(net162),
    .A2(net10),
    .B1(_0492_),
    .B2(net13),
    .X(_0099_));
 sky130_fd_sc_hd__o31a_2 _1014_ (.A1(eco_net_load_27),
    .A2(eco_net_load_7),
    .A3(_0390_),
    .B1(net22),
    .X(_0493_));
 sky130_fd_sc_hd__o31ai_2 _1015_ (.A1(eco_net_load_27),
    .A2(eco_net_load_7),
    .A3(_0390_),
    .B1(net22),
    .Y(_0494_));
 sky130_fd_sc_hd__nand2_2 _1016_ (.A(_0410_),
    .B(net8),
    .Y(_0495_));
 sky130_fd_sc_hd__nand2_2 _1017_ (.A(_0245_),
    .B(_0409_),
    .Y(_0496_));
 sky130_fd_sc_hd__o211a_2 _1018_ (.A1(\u_apb_uart_core.u_uart_rx.state[4] ),
    .A2(_0410_),
    .B1(_0494_),
    .C1(_0496_),
    .X(_0497_));
 sky130_fd_sc_hd__xnor2_2 _1019_ (.A(net40),
    .B(\u_apb_uart_core.u_uart_rx.parity_acc ),
    .Y(_0498_));
 sky130_fd_sc_hd__or2_2 _1020_ (.A(\u_apb_uart_core.parity_type ),
    .B(_0498_),
    .X(_0499_));
 sky130_fd_sc_hd__nand2_2 _1021_ (.A(\u_apb_uart_core.parity_type ),
    .B(_0498_),
    .Y(_0500_));
 sky130_fd_sc_hd__and3_2 _1022_ (.A(_0409_),
    .B(_0499_),
    .C(_0500_),
    .X(_0501_));
 sky130_fd_sc_hd__mux2_1 _1023_ (.A0(net136),
    .A1(_0501_),
    .S(_0497_),
    .X(_0100_));
 sky130_fd_sc_hd__nor3_2 _1024_ (.A(\u_apb_uart_core.u_uart_rx.state[2] ),
    .B(\u_apb_uart_core.u_uart_rx.state[4] ),
    .C(\u_apb_uart_core.u_uart_rx.state[3] ),
    .Y(_0502_));
 sky130_fd_sc_hd__nand2_2 _1025_ (.A(_0246_),
    .B(_0502_),
    .Y(_0503_));
 sky130_fd_sc_hd__a211oi_2 _1026_ (.A1(_0370_),
    .A2(_0503_),
    .B1(_0493_),
    .C1(\u_apb_uart_core.u_rx_sync.sync_ff ),
    .Y(_0504_));
 sky130_fd_sc_hd__o21a_2 _1027_ (.A1(net179),
    .A2(_0504_),
    .B1(_0495_),
    .X(_0101_));
 sky130_fd_sc_hd__a21oi_2 _1028_ (.A1(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .A2(_0218_),
    .B1(_0493_),
    .Y(_0505_));
 sky130_fd_sc_hd__a22o_2 _1029_ (.A1(net254),
    .A2(_0493_),
    .B1(_0505_),
    .B2(eco_net_load_14),
    .X(_0102_));
 sky130_fd_sc_hd__a31o_2 _1030_ (.A1(_0244_),
    .A2(_0365_),
    .A3(_0409_),
    .B1(_0493_),
    .X(_0506_));
 sky130_fd_sc_hd__o21a_2 _1031_ (.A1(net236),
    .A2(net7),
    .B1(_0506_),
    .X(_0103_));
 sky130_fd_sc_hd__a31o_2 _1032_ (.A1(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .A2(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ),
    .A3(net7),
    .B1(net268),
    .X(_0507_));
 sky130_fd_sc_hd__nor2_2 _1033_ (.A(_0367_),
    .B(_0493_),
    .Y(_0508_));
 sky130_fd_sc_hd__o211a_2 _1034_ (.A1(_0367_),
    .A2(_0493_),
    .B1(_0495_),
    .C1(_0507_),
    .X(_0104_));
 sky130_fd_sc_hd__nand2_2 _1035_ (.A(_0368_),
    .B(_0409_),
    .Y(_0509_));
 sky130_fd_sc_hd__nand2_2 _1036_ (.A(net7),
    .B(_0509_),
    .Y(_0510_));
 sky130_fd_sc_hd__o21a_2 _1037_ (.A1(net257),
    .A2(_0508_),
    .B1(_0510_),
    .X(_0105_));
 sky130_fd_sc_hd__and3_2 _1038_ (.A(_0409_),
    .B(net7),
    .C(_0509_),
    .X(_0511_));
 sky130_fd_sc_hd__mux2_1 _1039_ (.A0(_0511_),
    .A1(_0510_),
    .S(net42),
    .X(_0106_));
 sky130_fd_sc_hd__xor2_2 _1040_ (.A(eco_net_load_26),
    .B(net41),
    .X(_0512_));
 sky130_fd_sc_hd__a22o_2 _1041_ (.A1(eco_net_load_25),
    .A2(_0510_),
    .B1(_0511_),
    .B2(_0512_),
    .X(_0107_));
 sky130_fd_sc_hd__nand2_2 _1042_ (.A(eco_net_load_26),
    .B(eco_net_load_25),
    .Y(_0513_));
 sky130_fd_sc_hd__xnor2_2 _1043_ (.A(eco_net_load_5),
    .B(_0513_),
    .Y(_0514_));
 sky130_fd_sc_hd__a22o_2 _1044_ (.A1(eco_net_load_5),
    .A2(_0510_),
    .B1(_0511_),
    .B2(_0514_),
    .X(_0108_));
 sky130_fd_sc_hd__nor2_2 _1045_ (.A(_0223_),
    .B(_0513_),
    .Y(_0515_));
 sky130_fd_sc_hd__xor2_2 _1046_ (.A(\u_apb_uart_core.u_uart_rx.bit_idx[3] ),
    .B(_0515_),
    .X(_0516_));
 sky130_fd_sc_hd__a22o_2 _1047_ (.A1(net247),
    .A2(_0510_),
    .B1(_0511_),
    .B2(_0516_),
    .X(_0109_));
 sky130_fd_sc_hd__o211a_2 _1048_ (.A1(\u_apb_uart_core.u_uart_rx.state[2] ),
    .A2(_0410_),
    .B1(_0494_),
    .C1(_0496_),
    .X(_0517_));
 sky130_fd_sc_hd__or3b_2 _1049_ (.A(eco_net_load_25),
    .B(eco_net_load_5),
    .C_N(eco_net_load_26),
    .X(_0518_));
 sky130_fd_sc_hd__mux2_1 _1050_ (.A0(eco_net_load_24),
    .A1(\u_apb_uart_core.rx_data[0] ),
    .S(_0518_),
    .X(_0519_));
 sky130_fd_sc_hd__and3_2 _1051_ (.A(_0218_),
    .B(eco_net_load_14),
    .C(_0519_),
    .X(_0520_));
 sky130_fd_sc_hd__mux2_1 _1052_ (.A0(net178),
    .A1(_0520_),
    .S(_0517_),
    .X(_0110_));
 sky130_fd_sc_hd__or3b_2 _1053_ (.A(net42),
    .B(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .C_N(net41),
    .X(_0521_));
 sky130_fd_sc_hd__mux2_1 _1054_ (.A0(eco_net_load_24),
    .A1(\u_apb_uart_core.rx_data[1] ),
    .S(_0521_),
    .X(_0522_));
 sky130_fd_sc_hd__and3_2 _1055_ (.A(_0218_),
    .B(eco_net_load_13),
    .C(_0522_),
    .X(_0523_));
 sky130_fd_sc_hd__mux2_1 _1056_ (.A0(net194),
    .A1(_0523_),
    .S(_0517_),
    .X(_0111_));
 sky130_fd_sc_hd__a31o_2 _1057_ (.A1(net42),
    .A2(net41),
    .A3(_0223_),
    .B1(\u_apb_uart_core.rx_data[2] ),
    .X(_0524_));
 sky130_fd_sc_hd__o311a_2 _1058_ (.A1(net40),
    .A2(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .A3(_0513_),
    .B1(_0524_),
    .C1(_0409_),
    .X(_0525_));
 sky130_fd_sc_hd__mux2_1 _1059_ (.A0(net177),
    .A1(_0525_),
    .S(_0517_),
    .X(_0112_));
 sky130_fd_sc_hd__or3_2 _1060_ (.A(\u_apb_uart_core.u_uart_rx.bit_idx[0] ),
    .B(\u_apb_uart_core.u_uart_rx.bit_idx[1] ),
    .C(_0223_),
    .X(_0526_));
 sky130_fd_sc_hd__mux2_1 _1061_ (.A0(net40),
    .A1(\u_apb_uart_core.rx_data[3] ),
    .S(_0526_),
    .X(_0527_));
 sky130_fd_sc_hd__and3_2 _1062_ (.A(_0218_),
    .B(net22),
    .C(_0527_),
    .X(_0528_));
 sky130_fd_sc_hd__mux2_1 _1063_ (.A0(net174),
    .A1(_0528_),
    .S(_0517_),
    .X(_0113_));
 sky130_fd_sc_hd__and3b_2 _1064_ (.A_N(eco_net_load_25),
    .B(eco_net_load_5),
    .C(eco_net_load_26),
    .X(_0529_));
 sky130_fd_sc_hd__mux2_1 _1065_ (.A0(\u_apb_uart_core.rx_data[4] ),
    .A1(eco_net_load_24),
    .S(_0529_),
    .X(_0530_));
 sky130_fd_sc_hd__and3_2 _1066_ (.A(_0218_),
    .B(eco_net_load_13),
    .C(_0530_),
    .X(_0531_));
 sky130_fd_sc_hd__mux2_1 _1067_ (.A0(net190),
    .A1(_0531_),
    .S(_0517_),
    .X(_0114_));
 sky130_fd_sc_hd__and3b_2 _1068_ (.A_N(eco_net_load_26),
    .B(eco_net_load_25),
    .C(eco_net_load_5),
    .X(_0532_));
 sky130_fd_sc_hd__mux2_1 _1069_ (.A0(\u_apb_uart_core.rx_data[5] ),
    .A1(eco_net_load_24),
    .S(_0532_),
    .X(_0533_));
 sky130_fd_sc_hd__and3_2 _1070_ (.A(_0218_),
    .B(eco_net_load_13),
    .C(_0533_),
    .X(_0534_));
 sky130_fd_sc_hd__mux2_1 _1071_ (.A0(net189),
    .A1(_0534_),
    .S(_0517_),
    .X(_0115_));
 sky130_fd_sc_hd__mux2_1 _1072_ (.A0(\u_apb_uart_core.rx_data[6] ),
    .A1(eco_net_load_24),
    .S(_0515_),
    .X(_0535_));
 sky130_fd_sc_hd__and3_2 _1073_ (.A(_0218_),
    .B(eco_net_load_14),
    .C(_0535_),
    .X(_0536_));
 sky130_fd_sc_hd__mux2_1 _1074_ (.A0(net181),
    .A1(_0536_),
    .S(_0517_),
    .X(_0116_));
 sky130_fd_sc_hd__or3_2 _1075_ (.A(net42),
    .B(net41),
    .C(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .X(_0537_));
 sky130_fd_sc_hd__mux2_1 _1076_ (.A0(net40),
    .A1(\u_apb_uart_core.rx_data[7] ),
    .S(_0537_),
    .X(_0538_));
 sky130_fd_sc_hd__and3_2 _1077_ (.A(_0218_),
    .B(eco_net_load_13),
    .C(_0538_),
    .X(_0539_));
 sky130_fd_sc_hd__mux2_1 _1078_ (.A0(net184),
    .A1(_0539_),
    .S(_0517_),
    .X(_0117_));
 sky130_fd_sc_hd__or2_2 _1079_ (.A(\u_apb_uart_core.u_rx_sync.sync_ff ),
    .B(net17),
    .X(_0540_));
 sky130_fd_sc_hd__mux2_1 _1080_ (.A0(_0540_),
    .A1(\u_apb_uart_core.u_uart_rx.rx_prev ),
    .S(_0364_),
    .X(_0118_));
 sky130_fd_sc_hd__nor2_2 _1081_ (.A(_0410_),
    .B(_0498_),
    .Y(_0541_));
 sky130_fd_sc_hd__mux2_1 _1082_ (.A0(net210),
    .A1(_0541_),
    .S(_0517_),
    .X(_0119_));
 sky130_fd_sc_hd__a31o_2 _1083_ (.A1(net8),
    .A2(_0502_),
    .A3(_0509_),
    .B1(net264),
    .X(_0542_));
 sky130_fd_sc_hd__and2_2 _1084_ (.A(_0495_),
    .B(_0542_),
    .X(_0120_));
 sky130_fd_sc_hd__or2_2 _1085_ (.A(\u_apb_uart_core.u_uart_tx.state[2] ),
    .B(\u_apb_uart_core.u_uart_tx.state[5] ),
    .X(_0543_));
 sky130_fd_sc_hd__or2_2 _1086_ (.A(\u_apb_uart_core.u_uart_tx.state[1] ),
    .B(_0543_),
    .X(_0544_));
 sky130_fd_sc_hd__or2_2 _1087_ (.A(\u_apb_uart_core.u_uart_tx.state[4] ),
    .B(_0544_),
    .X(_0545_));
 sky130_fd_sc_hd__nand2_2 _1088_ (.A(net24),
    .B(_0545_),
    .Y(_0546_));
 sky130_fd_sc_hd__and2_2 _1089_ (.A(net24),
    .B(_0545_),
    .X(_0547_));
 sky130_fd_sc_hd__o21ai_2 _1090_ (.A1(_0240_),
    .A2(net12),
    .B1(eco_net_load_10),
    .Y(_0548_));
 sky130_fd_sc_hd__o211a_2 _1091_ (.A1(_0349_),
    .A2(_0544_),
    .B1(_0548_),
    .C1(_0357_),
    .X(_0549_));
 sky130_fd_sc_hd__nand2_2 _1092_ (.A(\u_apb_uart_core.u_uart_tx.state[5] ),
    .B(_0238_),
    .Y(_0550_));
 sky130_fd_sc_hd__o211a_2 _1093_ (.A1(\u_apb_uart_core.u_uart_tx.parity_bit ),
    .A2(_0216_),
    .B1(_0238_),
    .C1(\u_apb_uart_core.u_uart_tx.state[5] ),
    .X(_0551_));
 sky130_fd_sc_hd__a211o_2 _1094_ (.A1(\u_apb_uart_core.u_uart_tx.shift_reg[0] ),
    .A2(_0550_),
    .B1(_0551_),
    .C1(\u_apb_uart_core.u_uart_tx.state[1] ),
    .X(_0552_));
 sky130_fd_sc_hd__a22o_2 _1095_ (.A1(_0355_),
    .A2(_0546_),
    .B1(_0552_),
    .B2(_0545_),
    .X(_0553_));
 sky130_fd_sc_hd__mux2_1 _1096_ (.A0(\u_apb_uart_core.tx ),
    .A1(_0553_),
    .S(_0549_),
    .X(_0121_));
 sky130_fd_sc_hd__nor2_2 _1097_ (.A(net18),
    .B(_0545_),
    .Y(_0554_));
 sky130_fd_sc_hd__and2b_2 _1098_ (.A_N(\u_apb_uart_core.u_uart_tx.state[3] ),
    .B(eco_net_load_4),
    .X(_0555_));
 sky130_fd_sc_hd__inv_2 _1099_ (.A(_0555_),
    .Y(_0556_));
 sky130_fd_sc_hd__a21o_2 _1100_ (.A1(net12),
    .A2(net16),
    .B1(_0555_),
    .X(_0557_));
 sky130_fd_sc_hd__or2_2 _1101_ (.A(_0356_),
    .B(_0557_),
    .X(_0558_));
 sky130_fd_sc_hd__or3_2 _1102_ (.A(_0356_),
    .B(_0546_),
    .C(_0557_),
    .X(_0559_));
 sky130_fd_sc_hd__or4_2 _1103_ (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ),
    .B(_0356_),
    .C(_0546_),
    .D(_0557_),
    .X(_0560_));
 sky130_fd_sc_hd__a21bo_2 _1104_ (.A1(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ),
    .A2(_0558_),
    .B1_N(_0560_),
    .X(_0122_));
 sky130_fd_sc_hd__xnor2_2 _1105_ (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ),
    .B(\u_apb_uart_core.u_uart_tx.tick_cnt[1] ),
    .Y(_0561_));
 sky130_fd_sc_hd__a2bb2o_2 _1106_ (.A1_N(_0559_),
    .A2_N(_0561_),
    .B1(\u_apb_uart_core.u_uart_tx.tick_cnt[1] ),
    .B2(_0558_),
    .X(_0123_));
 sky130_fd_sc_hd__a21oi_2 _1107_ (.A1(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ),
    .A2(\u_apb_uart_core.u_uart_tx.tick_cnt[1] ),
    .B1(\u_apb_uart_core.u_uart_tx.tick_cnt[2] ),
    .Y(_0562_));
 sky130_fd_sc_hd__or2_2 _1108_ (.A(_0239_),
    .B(_0562_),
    .X(_0563_));
 sky130_fd_sc_hd__a2bb2o_2 _1109_ (.A1_N(_0559_),
    .A2_N(_0563_),
    .B1(net245),
    .B2(_0558_),
    .X(_0124_));
 sky130_fd_sc_hd__or2_2 _1110_ (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[3] ),
    .B(_0239_),
    .X(_0564_));
 sky130_fd_sc_hd__nand2_2 _1111_ (.A(_0240_),
    .B(_0564_),
    .Y(_0565_));
 sky130_fd_sc_hd__a2bb2o_2 _1112_ (.A1_N(_0559_),
    .A2_N(_0565_),
    .B1(net258),
    .B2(_0558_),
    .X(_0125_));
 sky130_fd_sc_hd__nand3_2 _1113_ (.A(_0357_),
    .B(_0548_),
    .C(_0556_),
    .Y(_0566_));
 sky130_fd_sc_hd__or4_2 _1114_ (.A(_0347_),
    .B(_0356_),
    .C(_0546_),
    .D(_0555_),
    .X(_0567_));
 sky130_fd_sc_hd__a41o_2 _1115_ (.A1(eco_net_nor_35),
    .A2(_0357_),
    .A3(eco_net_load_10),
    .A4(_0556_),
    .B1(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .X(_0568_));
 sky130_fd_sc_hd__o21a_2 _1116_ (.A1(_0217_),
    .A2(_0566_),
    .B1(_0568_),
    .X(_0126_));
 sky130_fd_sc_hd__xnor2_2 _1117_ (.A(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .B(\u_apb_uart_core.u_uart_tx.bit_idx[1] ),
    .Y(_0569_));
 sky130_fd_sc_hd__a2bb2o_2 _1118_ (.A1_N(_0567_),
    .A2_N(_0569_),
    .B1(\u_apb_uart_core.u_uart_tx.bit_idx[1] ),
    .B2(_0566_),
    .X(_0127_));
 sky130_fd_sc_hd__and3_2 _1119_ (.A(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .B(\u_apb_uart_core.u_uart_tx.bit_idx[1] ),
    .C(\u_apb_uart_core.u_uart_tx.bit_idx[2] ),
    .X(_0570_));
 sky130_fd_sc_hd__a21oi_2 _1120_ (.A1(\u_apb_uart_core.u_uart_tx.bit_idx[0] ),
    .A2(\u_apb_uart_core.u_uart_tx.bit_idx[1] ),
    .B1(\u_apb_uart_core.u_uart_tx.bit_idx[2] ),
    .Y(_0571_));
 sky130_fd_sc_hd__or2_2 _1121_ (.A(_0570_),
    .B(_0571_),
    .X(_0572_));
 sky130_fd_sc_hd__a2bb2o_2 _1122_ (.A1_N(_0567_),
    .A2_N(_0572_),
    .B1(net249),
    .B2(_0566_),
    .X(_0128_));
 sky130_fd_sc_hd__xnor2_2 _1123_ (.A(\u_apb_uart_core.u_uart_tx.bit_idx[3] ),
    .B(_0570_),
    .Y(_0573_));
 sky130_fd_sc_hd__a2bb2o_2 _1124_ (.A1_N(_0573_),
    .A2_N(_0567_),
    .B1(_0566_),
    .B2(net255),
    .X(_0129_));
 sky130_fd_sc_hd__a41oi_2 _1125_ (.A1(\u_apb_uart_core.u_uart_tx.tick_cnt[3] ),
    .A2(_0239_),
    .A3(_0543_),
    .A4(_0550_),
    .B1(_0546_),
    .Y(_0574_));
 sky130_fd_sc_hd__a221o_2 _1126_ (.A1(net12),
    .A2(net16),
    .B1(eco_net_nor_38),
    .B2(_0358_),
    .C1(_0574_),
    .X(_0575_));
 sky130_fd_sc_hd__nor2_2 _1127_ (.A(_0354_),
    .B(_0575_),
    .Y(_0576_));
 sky130_fd_sc_hd__a22o_2 _1128_ (.A1(net146),
    .A2(net16),
    .B1(eco_net_load_4),
    .B2(\u_apb_uart_core.tx_data[0] ),
    .X(_0577_));
 sky130_fd_sc_hd__mux2_1 _1129_ (.A0(net169),
    .A1(_0577_),
    .S(eco_net_nor_39),
    .X(_0130_));
 sky130_fd_sc_hd__a22o_2 _1130_ (.A1(net141),
    .A2(net16),
    .B1(eco_net_nor_38),
    .B2(\u_apb_uart_core.tx_data[1] ),
    .X(_0578_));
 sky130_fd_sc_hd__mux2_1 _1131_ (.A0(net146),
    .A1(_0578_),
    .S(eco_net_nor_39),
    .X(_0131_));
 sky130_fd_sc_hd__a22o_2 _1132_ (.A1(net131),
    .A2(net16),
    .B1(eco_net_nor_38),
    .B2(\u_apb_uart_core.tx_data[2] ),
    .X(_0579_));
 sky130_fd_sc_hd__mux2_1 _1133_ (.A0(net141),
    .A1(_0579_),
    .S(eco_net_nor_39),
    .X(_0132_));
 sky130_fd_sc_hd__a22o_2 _1134_ (.A1(\u_apb_uart_core.u_uart_tx.shift_reg[4] ),
    .A2(_0547_),
    .B1(eco_net_nor_38),
    .B2(\u_apb_uart_core.tx_data[3] ),
    .X(_0580_));
 sky130_fd_sc_hd__mux2_1 _1135_ (.A0(net131),
    .A1(_0580_),
    .S(eco_net_nor_39),
    .X(_0133_));
 sky130_fd_sc_hd__a22o_2 _1136_ (.A1(net128),
    .A2(_0547_),
    .B1(eco_net_nor_38),
    .B2(\u_apb_uart_core.tx_data[4] ),
    .X(_0581_));
 sky130_fd_sc_hd__mux2_1 _1137_ (.A0(net135),
    .A1(_0581_),
    .S(eco_net_nor_39),
    .X(_0134_));
 sky130_fd_sc_hd__nand2_2 _1138_ (.A(\u_apb_uart_core.tx_data[5] ),
    .B(_0232_),
    .Y(_0582_));
 sky130_fd_sc_hd__a32o_2 _1139_ (.A1(\u_apb_uart_core.tx_data[5] ),
    .A2(_0232_),
    .A3(eco_net_load_4),
    .B1(eco_net_load_10),
    .B2(\u_apb_uart_core.u_uart_tx.shift_reg[6] ),
    .X(_0583_));
 sky130_fd_sc_hd__mux2_1 _1140_ (.A0(net128),
    .A1(_0583_),
    .S(eco_net_nor_39),
    .X(_0135_));
 sky130_fd_sc_hd__nand2_2 _1141_ (.A(\u_apb_uart_core.data_bits[1] ),
    .B(\u_apb_uart_core.tx_data[6] ),
    .Y(_0584_));
 sky130_fd_sc_hd__a32o_2 _1142_ (.A1(\u_apb_uart_core.data_bits[1] ),
    .A2(\u_apb_uart_core.tx_data[6] ),
    .A3(eco_net_load_4),
    .B1(eco_net_load_10),
    .B2(\u_apb_uart_core.u_uart_tx.shift_reg[7] ),
    .X(_0585_));
 sky130_fd_sc_hd__mux2_1 _1143_ (.A0(net148),
    .A1(_0585_),
    .S(eco_net_nor_39),
    .X(_0136_));
 sky130_fd_sc_hd__and3_2 _1144_ (.A(\u_apb_uart_core.data_bits[0] ),
    .B(\u_apb_uart_core.data_bits[1] ),
    .C(\u_apb_uart_core.tx_data[7] ),
    .X(_0586_));
 sky130_fd_sc_hd__and2_2 _1145_ (.A(eco_net_load_4),
    .B(_0586_),
    .X(_0587_));
 sky130_fd_sc_hd__mux2_1 _1146_ (.A0(net161),
    .A1(_0587_),
    .S(eco_net_nor_39),
    .X(_0137_));
 sky130_fd_sc_hd__a21oi_2 _1147_ (.A1(net25),
    .A2(_0544_),
    .B1(_0219_),
    .Y(_0588_));
 sky130_fd_sc_hd__a41o_2 _1148_ (.A1(_0357_),
    .A2(_0548_),
    .A3(_0556_),
    .A4(_0588_),
    .B1(net252),
    .X(_0589_));
 sky130_fd_sc_hd__o21a_2 _1149_ (.A1(eco_net_load_10),
    .A2(_0566_),
    .B1(_0589_),
    .X(_0138_));
 sky130_fd_sc_hd__o311a_2 _1150_ (.A1(\u_apb_uart_core.u_uart_tx.state[3] ),
    .A2(_0358_),
    .A3(_0545_),
    .B1(net259),
    .C1(net25),
    .X(_0590_));
 sky130_fd_sc_hd__xor2_2 _1151_ (.A(\u_apb_uart_core.tx_data[2] ),
    .B(\u_apb_uart_core.tx_data[4] ),
    .X(_0591_));
 sky130_fd_sc_hd__xnor2_2 _1152_ (.A(_0582_),
    .B(_0591_),
    .Y(_0592_));
 sky130_fd_sc_hd__xnor2_2 _1153_ (.A(\u_apb_uart_core.tx_data[0] ),
    .B(\u_apb_uart_core.tx_data[1] ),
    .Y(_0593_));
 sky130_fd_sc_hd__xnor2_2 _1154_ (.A(_0592_),
    .B(_0593_),
    .Y(_0594_));
 sky130_fd_sc_hd__xor2_2 _1155_ (.A(\u_apb_uart_core.tx_data[3] ),
    .B(\u_apb_uart_core.parity_type ),
    .X(_0595_));
 sky130_fd_sc_hd__mux2_1 _1156_ (.A0(_0584_),
    .A1(\u_apb_uart_core.tx_data[6] ),
    .S(_0586_),
    .X(_0596_));
 sky130_fd_sc_hd__xnor2_2 _1157_ (.A(_0595_),
    .B(_0596_),
    .Y(_0597_));
 sky130_fd_sc_hd__xnor2_2 _1158_ (.A(_0594_),
    .B(_0597_),
    .Y(_0598_));
 sky130_fd_sc_hd__a31o_2 _1159_ (.A1(_0359_),
    .A2(_0555_),
    .A3(_0598_),
    .B1(_0590_),
    .X(_0139_));
 sky130_fd_sc_hd__mux2_1 _1160_ (.A0(net104),
    .A1(pwrite),
    .S(_0408_),
    .X(_0140_));
 sky130_fd_sc_hd__mux2_1 _1161_ (.A0(\pwdata[0] ),
    .A1(net209),
    .S(net19),
    .X(_0141_));
 sky130_fd_sc_hd__mux2_1 _1162_ (.A0(\pwdata[1] ),
    .A1(net118),
    .S(net19),
    .X(_0142_));
 sky130_fd_sc_hd__mux2_1 _1163_ (.A0(\pwdata[2] ),
    .A1(net195),
    .S(net19),
    .X(_0143_));
 sky130_fd_sc_hd__mux2_1 _1164_ (.A0(\pwdata[3] ),
    .A1(net206),
    .S(net19),
    .X(_0144_));
 sky130_fd_sc_hd__mux2_1 _1165_ (.A0(\pwdata[4] ),
    .A1(net139),
    .S(eco_net_load_12),
    .X(_0145_));
 sky130_fd_sc_hd__mux2_1 _1166_ (.A0(\pwdata[5] ),
    .A1(net142),
    .S(eco_net_load_12),
    .X(_0146_));
 sky130_fd_sc_hd__mux2_1 _1167_ (.A0(\pwdata[6] ),
    .A1(net201),
    .S(eco_net_load_12),
    .X(_0147_));
 sky130_fd_sc_hd__mux2_1 _1168_ (.A0(\pwdata[7] ),
    .A1(net187),
    .S(eco_net_load_12),
    .X(_0148_));
 sky130_fd_sc_hd__mux2_1 _1169_ (.A0(\pwdata[8] ),
    .A1(net198),
    .S(eco_net_load_12),
    .X(_0149_));
 sky130_fd_sc_hd__mux2_1 _1170_ (.A0(net159),
    .A1(\u_spi2apb.data_shift[8] ),
    .S(net20),
    .X(_0150_));
 sky130_fd_sc_hd__mux2_1 _1171_ (.A0(net108),
    .A1(net158),
    .S(net20),
    .X(_0151_));
 sky130_fd_sc_hd__mux2_1 _1172_ (.A0(net110),
    .A1(net173),
    .S(net20),
    .X(_0152_));
 sky130_fd_sc_hd__mux2_1 _1173_ (.A0(net126),
    .A1(net130),
    .S(net20),
    .X(_0153_));
 sky130_fd_sc_hd__mux2_1 _1174_ (.A0(net112),
    .A1(net122),
    .S(net20),
    .X(_0154_));
 sky130_fd_sc_hd__mux2_1 _1175_ (.A0(net123),
    .A1(net154),
    .S(net20),
    .X(_0155_));
 sky130_fd_sc_hd__mux2_1 _1176_ (.A0(net116),
    .A1(net155),
    .S(net20),
    .X(_0156_));
 sky130_fd_sc_hd__and2_2 _1177_ (.A(net38),
    .B(_0396_),
    .X(_0599_));
 sky130_fd_sc_hd__mux2_1 _1178_ (.A0(_0397_),
    .A1(_0599_),
    .S(\u_spi2apb.bit_count[0] ),
    .X(_0157_));
 sky130_fd_sc_hd__o21ai_2 _1179_ (.A1(\u_spi2apb.bit_count[1] ),
    .A2(\u_spi2apb.bit_count[0] ),
    .B1(_0397_),
    .Y(_0600_));
 sky130_fd_sc_hd__a2bb2o_2 _1180_ (.A1_N(_0398_),
    .A2_N(_0600_),
    .B1(_0599_),
    .B2(\u_spi2apb.bit_count[1] ),
    .X(_0158_));
 sky130_fd_sc_hd__or2_2 _1181_ (.A(\u_spi2apb.bit_count[2] ),
    .B(_0398_),
    .X(_0601_));
 sky130_fd_sc_hd__a32o_2 _1182_ (.A1(_0397_),
    .A2(_0400_),
    .A3(_0601_),
    .B1(_0599_),
    .B2(net265),
    .X(_0159_));
 sky130_fd_sc_hd__o21a_2 _1183_ (.A1(_0394_),
    .A2(_0400_),
    .B1(_0220_),
    .X(_0602_));
 sky130_fd_sc_hd__nor3_4 _1184_ (.A(_0220_),
    .B(_0395_),
    .C(_0400_),
    .Y(_0603_));
 sky130_fd_sc_hd__nor3_2 _1185_ (.A(net240),
    .B(_0602_),
    .C(eco_net_nor_40),
    .Y(_0160_));
 sky130_fd_sc_hd__a21oi_2 _1186_ (.A1(\u_spi2apb.bit_count[4] ),
    .A2(eco_net_nor_40),
    .B1(\u_spi2apb.u_cs_sync.sync_ff ),
    .Y(_0604_));
 sky130_fd_sc_hd__o21a_2 _1187_ (.A1(\u_spi2apb.bit_count[4] ),
    .A2(eco_net_nor_40),
    .B1(_0604_),
    .X(_0161_));
 sky130_fd_sc_hd__a21oi_2 _1188_ (.A1(\u_spi2apb.bit_count[4] ),
    .A2(eco_net_nor_40),
    .B1(\u_spi2apb.bit_count[5] ),
    .Y(_0605_));
 sky130_fd_sc_hd__nor2_2 _1189_ (.A(net228),
    .B(_0605_),
    .Y(_0162_));
 sky130_fd_sc_hd__a31o_2 _1190_ (.A1(net37),
    .A2(net125),
    .A3(_0406_),
    .B1(_0470_),
    .X(_0163_));
 sky130_fd_sc_hd__a21bo_2 _1191_ (.A1(eco_net_load_18),
    .A2(_0472_),
    .B1_N(_0471_),
    .X(_0164_));
 sky130_fd_sc_hd__mux2_1 _1192_ (.A0(_0472_),
    .A1(_0473_),
    .S(net32),
    .X(_0165_));
 sky130_fd_sc_hd__and2_2 _1193_ (.A(eco_net_load_22),
    .B(\u_spi2apb.cmd[4] ),
    .X(_0606_));
 sky130_fd_sc_hd__mux2_1 _1194_ (.A0(_0473_),
    .A1(_0606_),
    .S(net32),
    .X(_0166_));
 sky130_fd_sc_hd__and2_2 _1195_ (.A(eco_net_load_22),
    .B(\u_spi2apb.cmd[5] ),
    .X(_0607_));
 sky130_fd_sc_hd__mux2_1 _1196_ (.A0(_0606_),
    .A1(_0607_),
    .S(net32),
    .X(_0167_));
 sky130_fd_sc_hd__and2_2 _1197_ (.A(eco_net_load_22),
    .B(\u_spi2apb.cmd[6] ),
    .X(_0608_));
 sky130_fd_sc_hd__mux2_1 _1198_ (.A0(_0607_),
    .A1(_0608_),
    .S(net32),
    .X(_0168_));
 sky130_fd_sc_hd__nand2b_2 _1199_ (.A_N(\u_spi2apb.cmd[7] ),
    .B(eco_net_load_18),
    .Y(_0609_));
 sky130_fd_sc_hd__o211a_2 _1200_ (.A1(net246),
    .A2(eco_net_load_18),
    .B1(_0609_),
    .C1(net38),
    .X(_0169_));
 sky130_fd_sc_hd__nor2_4 _1201_ (.A(_0395_),
    .B(_0405_),
    .Y(_0610_));
 sky130_fd_sc_hd__or2_2 _1202_ (.A(_0395_),
    .B(_0405_),
    .X(_0611_));
 sky130_fd_sc_hd__or2_2 _1203_ (.A(\u_spi2apb.u_mosi_sync.sync_ff ),
    .B(net26),
    .X(_0612_));
 sky130_fd_sc_hd__o211a_2 _1204_ (.A1(net118),
    .A2(net28),
    .B1(_0612_),
    .C1(net39),
    .X(_0170_));
 sky130_fd_sc_hd__or2_2 _1205_ (.A(net241),
    .B(net26),
    .X(_0613_));
 sky130_fd_sc_hd__o211a_2 _1206_ (.A1(net195),
    .A2(net28),
    .B1(_0613_),
    .C1(net39),
    .X(_0171_));
 sky130_fd_sc_hd__or2_2 _1207_ (.A(\u_spi2apb.data_shift[1] ),
    .B(net26),
    .X(_0614_));
 sky130_fd_sc_hd__o211a_2 _1208_ (.A1(net206),
    .A2(net28),
    .B1(_0614_),
    .C1(net39),
    .X(_0172_));
 sky130_fd_sc_hd__or2_2 _1209_ (.A(\u_spi2apb.data_shift[2] ),
    .B(eco_net_load_15),
    .X(_0615_));
 sky130_fd_sc_hd__o211a_2 _1210_ (.A1(net139),
    .A2(net28),
    .B1(_0615_),
    .C1(net39),
    .X(_0173_));
 sky130_fd_sc_hd__or2_2 _1211_ (.A(\u_spi2apb.data_shift[3] ),
    .B(eco_net_load_15),
    .X(_0616_));
 sky130_fd_sc_hd__o211a_2 _1212_ (.A1(net142),
    .A2(eco_net_load_16),
    .B1(_0616_),
    .C1(eco_net_load_23),
    .X(_0174_));
 sky130_fd_sc_hd__or2_2 _1213_ (.A(\u_spi2apb.data_shift[4] ),
    .B(eco_net_load_15),
    .X(_0617_));
 sky130_fd_sc_hd__o211a_2 _1214_ (.A1(net201),
    .A2(eco_net_load_16),
    .B1(_0617_),
    .C1(eco_net_load_23),
    .X(_0175_));
 sky130_fd_sc_hd__or2_2 _1215_ (.A(\u_spi2apb.data_shift[5] ),
    .B(eco_net_load_15),
    .X(_0618_));
 sky130_fd_sc_hd__o211a_2 _1216_ (.A1(net187),
    .A2(eco_net_load_16),
    .B1(_0618_),
    .C1(eco_net_load_23),
    .X(_0176_));
 sky130_fd_sc_hd__or2_2 _1217_ (.A(net187),
    .B(eco_net_load_15),
    .X(_0619_));
 sky130_fd_sc_hd__o211a_2 _1218_ (.A1(net198),
    .A2(eco_net_load_16),
    .B1(_0619_),
    .C1(eco_net_load_23),
    .X(_0177_));
 sky130_fd_sc_hd__or2_2 _1219_ (.A(\u_spi2apb.data_shift[7] ),
    .B(net26),
    .X(_0620_));
 sky130_fd_sc_hd__o211a_2 _1220_ (.A1(net237),
    .A2(eco_net_load_16),
    .B1(_0620_),
    .C1(eco_net_load_23),
    .X(_0178_));
 sky130_fd_sc_hd__or2_2 _1221_ (.A(\u_spi2apb.data_shift[8] ),
    .B(net26),
    .X(_0621_));
 sky130_fd_sc_hd__o211a_2 _1222_ (.A1(net158),
    .A2(net28),
    .B1(_0621_),
    .C1(net39),
    .X(_0179_));
 sky130_fd_sc_hd__or2_2 _1223_ (.A(net242),
    .B(net27),
    .X(_0622_));
 sky130_fd_sc_hd__o211a_2 _1224_ (.A1(net173),
    .A2(net29),
    .B1(_0622_),
    .C1(_0215_),
    .X(_0180_));
 sky130_fd_sc_hd__or2_2 _1225_ (.A(net173),
    .B(net27),
    .X(_0623_));
 sky130_fd_sc_hd__o211a_2 _1226_ (.A1(net130),
    .A2(net29),
    .B1(_0623_),
    .C1(_0215_),
    .X(_0181_));
 sky130_fd_sc_hd__or2_2 _1227_ (.A(\u_spi2apb.data_shift[11] ),
    .B(net27),
    .X(_0624_));
 sky130_fd_sc_hd__o211a_2 _1228_ (.A1(net122),
    .A2(net29),
    .B1(_0624_),
    .C1(_0215_),
    .X(_0182_));
 sky130_fd_sc_hd__and2_2 _1229_ (.A(\u_spi2apb.data_shift[12] ),
    .B(net29),
    .X(_0625_));
 sky130_fd_sc_hd__and2_2 _1230_ (.A(eco_net_load_22),
    .B(\u_spi2apb.data_shift[13] ),
    .X(_0626_));
 sky130_fd_sc_hd__a22o_2 _1231_ (.A1(net37),
    .A2(_0625_),
    .B1(_0626_),
    .B2(net27),
    .X(_0183_));
 sky130_fd_sc_hd__a21o_2 _1232_ (.A1(eco_net_load_22),
    .A2(net155),
    .B1(net29),
    .X(_0627_));
 sky130_fd_sc_hd__o21a_2 _1233_ (.A1(net27),
    .A2(_0626_),
    .B1(_0627_),
    .X(_0184_));
 sky130_fd_sc_hd__or3_2 _1234_ (.A(_0400_),
    .B(_0404_),
    .C(eco_net_load_18),
    .X(_0190_));
 sky130_fd_sc_hd__o211a_2 _1235_ (.A1(net269),
    .A2(eco_net_nor_36),
    .B1(_0190_),
    .C1(net38),
    .X(_0185_));
 sky130_fd_sc_hd__mux2_1 _1236_ (.A0(\u_spi2apb.read_data[15] ),
    .A1(\u_spi2apb.read_data[14] ),
    .S(\u_spi2apb.bit_count[0] ),
    .X(_0191_));
 sky130_fd_sc_hd__nor2_2 _1237_ (.A(_0221_),
    .B(\u_spi2apb.bit_count[0] ),
    .Y(_0192_));
 sky130_fd_sc_hd__a221o_2 _1238_ (.A1(_0221_),
    .A2(_0191_),
    .B1(_0192_),
    .B2(\u_spi2apb.read_data[13] ),
    .C1(\u_spi2apb.bit_count[3] ),
    .X(_0193_));
 sky130_fd_sc_hd__a21o_2 _1239_ (.A1(\u_spi2apb.read_data[12] ),
    .A2(_0398_),
    .B1(_0193_),
    .X(_0194_));
 sky130_fd_sc_hd__mux2_1 _1240_ (.A0(\u_spi2apb.read_data[7] ),
    .A1(\u_spi2apb.read_data[6] ),
    .S(\u_spi2apb.bit_count[0] ),
    .X(_0195_));
 sky130_fd_sc_hd__a22o_2 _1241_ (.A1(\u_spi2apb.read_data[4] ),
    .A2(_0398_),
    .B1(_0195_),
    .B2(_0221_),
    .X(_0196_));
 sky130_fd_sc_hd__a211o_2 _1242_ (.A1(\u_spi2apb.read_data[5] ),
    .A2(_0192_),
    .B1(_0196_),
    .C1(_0220_),
    .X(_0197_));
 sky130_fd_sc_hd__a21oi_2 _1243_ (.A1(_0194_),
    .A2(_0197_),
    .B1(\u_spi2apb.bit_count[2] ),
    .Y(_0198_));
 sky130_fd_sc_hd__or4b_2 _1244_ (.A(pwrite),
    .B(\u_spi2apb.bit_count[4] ),
    .C(\u_spi2apb.cmd_err ),
    .D_N(\u_spi2apb.bit_count[5] ),
    .X(_0199_));
 sky130_fd_sc_hd__mux4_2 _1245_ (.A0(\u_spi2apb.read_data[3] ),
    .A1(\u_spi2apb.read_data[2] ),
    .A2(\u_spi2apb.read_data[1] ),
    .A3(\u_spi2apb.read_data[0] ),
    .S0(\u_spi2apb.bit_count[0] ),
    .S1(\u_spi2apb.bit_count[1] ),
    .X(_0200_));
 sky130_fd_sc_hd__mux2_1 _1246_ (.A0(\u_spi2apb.read_data[11] ),
    .A1(\u_spi2apb.read_data[10] ),
    .S(\u_spi2apb.bit_count[0] ),
    .X(_0201_));
 sky130_fd_sc_hd__a221o_2 _1247_ (.A1(\u_spi2apb.read_data[9] ),
    .A2(_0192_),
    .B1(_0201_),
    .B2(_0221_),
    .C1(\u_spi2apb.bit_count[3] ),
    .X(_0202_));
 sky130_fd_sc_hd__a21o_2 _1248_ (.A1(\u_spi2apb.read_data[8] ),
    .A2(_0398_),
    .B1(_0202_),
    .X(_0203_));
 sky130_fd_sc_hd__o21ai_2 _1249_ (.A1(_0220_),
    .A2(_0200_),
    .B1(_0203_),
    .Y(_0204_));
 sky130_fd_sc_hd__a211oi_2 _1250_ (.A1(\u_spi2apb.bit_count[2] ),
    .A2(_0204_),
    .B1(_0199_),
    .C1(_0198_),
    .Y(_0205_));
 sky130_fd_sc_hd__and2b_2 _1251_ (.A_N(\u_spi2apb.u_sclk_sync.sync_ff ),
    .B(\u_spi2apb.sclk_prev ),
    .X(_0206_));
 sky130_fd_sc_hd__a21oi_2 _1252_ (.A1(\u_spi2apb.apb_error ),
    .A2(_0398_),
    .B1(\u_spi2apb.cmd_err ),
    .Y(_0207_));
 sky130_fd_sc_hd__and4_2 _1253_ (.A(\u_spi2apb.bit_count[5] ),
    .B(_0220_),
    .C(\u_spi2apb.bit_count[4] ),
    .D(\u_spi2apb.bit_count[2] ),
    .X(_0208_));
 sky130_fd_sc_hd__o21ai_2 _1254_ (.A1(_0222_),
    .A2(_0192_),
    .B1(_0208_),
    .Y(_0209_));
 sky130_fd_sc_hd__o21ai_2 _1255_ (.A1(_0207_),
    .A2(_0209_),
    .B1(_0206_),
    .Y(_0210_));
 sky130_fd_sc_hd__o221a_2 _1256_ (.A1(net213),
    .A2(_0206_),
    .B1(_0210_),
    .B2(_0205_),
    .C1(net38),
    .X(_0186_));
 sky130_fd_sc_hd__a2bb2o_2 _1257_ (.A1_N(_0243_),
    .A2_N(_0267_),
    .B1(net34),
    .B2(net224),
    .X(_0187_));
 sky130_fd_sc_hd__nor3b_2 _1258_ (.A(net106),
    .B(\u_spi2apb.apb_state[0] ),
    .C_N(\u_spi2apb.request ),
    .Y(_0188_));
 sky130_fd_sc_hd__and2b_2 _1259_ (.A_N(\u_spi2apb.apb_state[1] ),
    .B(net172),
    .X(_0189_));
 sky130_fd_sc_hd__dfrtp_2 _1260_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0034_),
    .RESET_B(net77),
    .Q(\u_spi2apb.read_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1261_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0035_),
    .RESET_B(net67),
    .Q(\u_spi2apb.read_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1262_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0036_),
    .RESET_B(net67),
    .Q(\u_spi2apb.read_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1263_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0037_),
    .RESET_B(net77),
    .Q(\u_spi2apb.read_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1264_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0038_),
    .RESET_B(net79),
    .Q(\u_spi2apb.read_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1265_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0039_),
    .RESET_B(net67),
    .Q(\u_spi2apb.read_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1266_ (.CLK(clknet_5_25__leaf_clk),
    .D(_0040_),
    .RESET_B(net79),
    .Q(\u_spi2apb.read_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1267_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0041_),
    .RESET_B(net79),
    .Q(\u_spi2apb.read_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1268_ (.CLK(clknet_5_18__leaf_clk),
    .D(net152),
    .RESET_B(net67),
    .Q(\u_spi2apb.read_data[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1269_ (.CLK(clknet_5_18__leaf_clk),
    .D(net138),
    .RESET_B(eco_net_load_29),
    .Q(\u_spi2apb.read_data[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1270_ (.CLK(clknet_5_18__leaf_clk),
    .D(net157),
    .RESET_B(eco_net_load_29),
    .Q(\u_spi2apb.read_data[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1271_ (.CLK(clknet_5_18__leaf_clk),
    .D(net168),
    .RESET_B(net66),
    .Q(\u_spi2apb.read_data[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1272_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0046_),
    .RESET_B(net65),
    .Q(\u_spi2apb.read_data[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1273_ (.CLK(clknet_5_17__leaf_clk),
    .D(net183),
    .RESET_B(net65),
    .Q(\u_spi2apb.read_data[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1274_ (.CLK(clknet_5_17__leaf_clk),
    .D(net166),
    .RESET_B(net65),
    .Q(\u_spi2apb.read_data[14] ));
 sky130_fd_sc_hd__dfrtp_2 _1275_ (.CLK(clknet_5_18__leaf_clk),
    .D(net134),
    .RESET_B(net66),
    .Q(\u_spi2apb.read_data[15] ));
 sky130_fd_sc_hd__dfrtp_2 _1276_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0050_),
    .RESET_B(net73),
    .Q(\paddr[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1277_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0051_),
    .RESET_B(net68),
    .Q(\paddr[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1278_ (.CLK(clknet_5_23__leaf_clk),
    .D(net115),
    .RESET_B(net69),
    .Q(\paddr[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1279_ (.CLK(clknet_5_21__leaf_clk),
    .D(net121),
    .RESET_B(net69),
    .Q(\paddr[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1280_ (.CLK(clknet_5_28__leaf_clk),
    .D(net263),
    .RESET_B(eco_net_load_31),
    .Q(\u_apb_uart_core.tx_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1281_ (.CLK(clknet_5_24__leaf_clk),
    .D(net219),
    .RESET_B(net77),
    .Q(\u_apb_uart_core.tx_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1282_ (.CLK(clknet_5_13__leaf_clk),
    .D(net239),
    .RESET_B(net77),
    .Q(\u_apb_uart_core.tx_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1283_ (.CLK(clknet_5_29__leaf_clk),
    .D(net232),
    .RESET_B(eco_net_load_31),
    .Q(\u_apb_uart_core.tx_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1284_ (.CLK(clknet_5_25__leaf_clk),
    .D(net227),
    .RESET_B(net79),
    .Q(\u_apb_uart_core.tx_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1285_ (.CLK(clknet_5_24__leaf_clk),
    .D(net215),
    .RESET_B(net77),
    .Q(\u_apb_uart_core.tx_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1286_ (.CLK(clknet_5_25__leaf_clk),
    .D(net244),
    .RESET_B(net77),
    .Q(\u_apb_uart_core.tx_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1287_ (.CLK(clknet_5_13__leaf_clk),
    .D(net171),
    .RESET_B(net77),
    .Q(\u_apb_uart_core.tx_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1288_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0062_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.data_bits[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1289_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0063_),
    .RESET_B(net57),
    .Q(\u_apb_uart_core.data_bits[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1290_ (.CLK(clknet_5_15__leaf_clk),
    .D(net221),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.stop_bits ));
 sky130_fd_sc_hd__dfrtp_2 _1291_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0065_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.parity_en ));
 sky130_fd_sc_hd__dfrtp_2 _1292_ (.CLK(clknet_5_13__leaf_clk),
    .D(_0066_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.parity_type ));
 sky130_fd_sc_hd__dfrtp_2 _1293_ (.CLK(clknet_5_12__leaf_clk),
    .D(net212),
    .RESET_B(net60),
    .Q(\u_apb_uart_core.tx_dis ));
 sky130_fd_sc_hd__dfrtp_2 _1294_ (.CLK(clknet_5_13__leaf_clk),
    .D(net204),
    .RESET_B(net60),
    .Q(\u_apb_uart_core.rx_dis ));
 sky130_fd_sc_hd__dfstp_2 _1295_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0069_),
    .SET_B(net49),
    .Q(\u_apb_uart_core.div_int[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1296_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0070_),
    .RESET_B(net49),
    .Q(\u_apb_uart_core.div_int[1] ));
 sky130_fd_sc_hd__dfstp_2 _1297_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0071_),
    .SET_B(net49),
    .Q(\u_apb_uart_core.div_int[2] ));
 sky130_fd_sc_hd__dfstp_2 _1298_ (.CLK(clknet_5_7__leaf_clk),
    .D(_0072_),
    .SET_B(net67),
    .Q(\u_apb_uart_core.div_int[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1299_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0073_),
    .RESET_B(net47),
    .Q(\u_apb_uart_core.div_int[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1300_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0074_),
    .RESET_B(net47),
    .Q(\u_apb_uart_core.div_int[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1301_ (.CLK(clknet_5_6__leaf_clk),
    .D(net261),
    .RESET_B(net47),
    .Q(\u_apb_uart_core.div_int[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1302_ (.CLK(clknet_5_3__leaf_clk),
    .D(net235),
    .RESET_B(net47),
    .Q(\u_apb_uart_core.div_int[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1303_ (.CLK(clknet_5_18__leaf_clk),
    .D(net223),
    .RESET_B(net63),
    .Q(\u_apb_uart_core.div_int[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1304_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0078_),
    .RESET_B(net64),
    .Q(\u_apb_uart_core.div_int[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1305_ (.CLK(clknet_5_16__leaf_clk),
    .D(net109),
    .RESET_B(net64),
    .Q(\u_apb_uart_core.div_int[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1306_ (.CLK(clknet_5_16__leaf_clk),
    .D(net111),
    .RESET_B(net64),
    .Q(\u_apb_uart_core.div_int[11] ));
 sky130_fd_sc_hd__dfstp_2 _1307_ (.CLK(clknet_5_16__leaf_clk),
    .D(net127),
    .SET_B(net64),
    .Q(\u_apb_uart_core.div_frac[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1308_ (.CLK(clknet_5_17__leaf_clk),
    .D(net113),
    .RESET_B(eco_net_load_29),
    .Q(\u_apb_uart_core.div_frac[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1309_ (.CLK(clknet_5_16__leaf_clk),
    .D(net124),
    .RESET_B(eco_net_load_29),
    .Q(\u_apb_uart_core.div_frac[2] ));
 sky130_fd_sc_hd__dfstp_2 _1310_ (.CLK(clknet_5_16__leaf_clk),
    .D(net117),
    .SET_B(net64),
    .Q(\u_apb_uart_core.div_frac[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1311_ (.CLK(clknet_5_7__leaf_clk),
    .D(net176),
    .RESET_B(net48),
    .Q(\u_apb_uart_core.u_apb_regs.ier[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1312_ (.CLK(clknet_5_7__leaf_clk),
    .D(net186),
    .RESET_B(net49),
    .Q(\u_apb_uart_core.u_apb_regs.ier[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1313_ (.CLK(clknet_5_12__leaf_clk),
    .D(net192),
    .RESET_B(net49),
    .Q(\u_apb_uart_core.u_apb_regs.ier[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1314_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0088_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1315_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0089_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1316_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0090_),
    .RESET_B(net52),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1317_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0091_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1318_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0092_),
    .RESET_B(net54),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1319_ (.CLK(clknet_5_3__leaf_clk),
    .D(_0093_),
    .RESET_B(net54),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1320_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0094_),
    .RESET_B(net54),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1321_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0095_),
    .RESET_B(net54),
    .Q(\u_apb_uart_core.u_apb_regs.rxdata[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1322_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0096_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.acc[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1323_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0097_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.acc[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1324_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0098_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.acc[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1325_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0099_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.acc[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1326_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0100_),
    .RESET_B(net59),
    .Q(\u_apb_uart_core.rx_parity_err ));
 sky130_fd_sc_hd__dfrtp_2 _1327_ (.CLK(clknet_5_11__leaf_clk),
    .D(net180),
    .RESET_B(net55),
    .Q(\u_apb_uart_core.rx_frame_err ));
 sky130_fd_sc_hd__dfrtp_2 _1328_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0102_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1329_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0103_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1330_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0104_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.tick_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1331_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0105_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.tick_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1332_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0106_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.bit_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1333_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0107_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.bit_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1334_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0108_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.bit_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1335_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0109_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.bit_idx[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1336_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0110_),
    .RESET_B(net52),
    .Q(\u_apb_uart_core.rx_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1337_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0111_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.rx_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1338_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0112_),
    .RESET_B(net52),
    .Q(\u_apb_uart_core.rx_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1339_ (.CLK(clknet_5_9__leaf_clk),
    .D(_0113_),
    .RESET_B(net54),
    .Q(\u_apb_uart_core.rx_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1340_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0114_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.rx_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1341_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0115_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.rx_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1342_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0116_),
    .RESET_B(net52),
    .Q(\u_apb_uart_core.rx_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1343_ (.CLK(clknet_5_8__leaf_clk),
    .D(_0117_),
    .RESET_B(net53),
    .Q(\u_apb_uart_core.rx_data[7] ));
 sky130_fd_sc_hd__dfstp_2 _1344_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0118_),
    .SET_B(net75),
    .Q(\u_apb_uart_core.u_uart_rx.rx_prev ));
 sky130_fd_sc_hd__dfrtp_2 _1345_ (.CLK(clknet_5_11__leaf_clk),
    .D(_0119_),
    .RESET_B(net61),
    .Q(\u_apb_uart_core.u_uart_rx.parity_acc ));
 sky130_fd_sc_hd__dfrtp_2 _1346_ (.CLK(clknet_5_10__leaf_clk),
    .D(_0120_),
    .RESET_B(net56),
    .Q(\u_apb_uart_core.u_uart_rx.stop_idx ));
 sky130_fd_sc_hd__dfstp_2 _1347_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0121_),
    .SET_B(net75),
    .Q(\u_apb_uart_core.tx ));
 sky130_fd_sc_hd__dfrtp_2 _1348_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0122_),
    .RESET_B(net80),
    .Q(\u_apb_uart_core.u_uart_tx.tick_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1349_ (.CLK(clknet_5_31__leaf_clk),
    .D(_0123_),
    .RESET_B(net80),
    .Q(\u_apb_uart_core.u_uart_tx.tick_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1350_ (.CLK(clknet_5_31__leaf_clk),
    .D(_0124_),
    .RESET_B(net80),
    .Q(\u_apb_uart_core.u_uart_tx.tick_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1351_ (.CLK(clknet_5_31__leaf_clk),
    .D(_0125_),
    .RESET_B(net80),
    .Q(\u_apb_uart_core.u_uart_tx.tick_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1352_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0126_),
    .RESET_B(net74),
    .Q(\u_apb_uart_core.u_uart_tx.bit_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1353_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0127_),
    .RESET_B(net75),
    .Q(\u_apb_uart_core.u_uart_tx.bit_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1354_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0128_),
    .RESET_B(net75),
    .Q(\u_apb_uart_core.u_uart_tx.bit_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1355_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0129_),
    .RESET_B(net75),
    .Q(\u_apb_uart_core.u_uart_tx.bit_idx[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1356_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0130_),
    .RESET_B(net80),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1357_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0131_),
    .RESET_B(net82),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1358_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0132_),
    .RESET_B(eco_net_load_31),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1359_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0133_),
    .RESET_B(net78),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1360_ (.CLK(clknet_5_30__leaf_clk),
    .D(_0134_),
    .RESET_B(eco_net_load_31),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1361_ (.CLK(clknet_5_25__leaf_clk),
    .D(net129),
    .RESET_B(net79),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1362_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0136_),
    .RESET_B(net76),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1363_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0137_),
    .RESET_B(net76),
    .Q(\u_apb_uart_core.u_uart_tx.shift_reg[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1364_ (.CLK(clknet_5_24__leaf_clk),
    .D(_0138_),
    .RESET_B(net76),
    .Q(\u_apb_uart_core.u_uart_tx.stop_idx ));
 sky130_fd_sc_hd__dfrtp_2 _1365_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0139_),
    .RESET_B(net81),
    .Q(\u_apb_uart_core.u_uart_tx.parity_bit ));
 sky130_fd_sc_hd__dfrtp_2 _1366_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0140_),
    .RESET_B(net69),
    .Q(pwrite));
 sky130_fd_sc_hd__dfrtp_2 _1367_ (.CLK(clknet_5_28__leaf_clk),
    .D(net217),
    .RESET_B(net72),
    .Q(\pwdata[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1368_ (.CLK(clknet_5_6__leaf_clk),
    .D(net119),
    .RESET_B(net62),
    .Q(\pwdata[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1369_ (.CLK(clknet_5_6__leaf_clk),
    .D(net196),
    .RESET_B(net49),
    .Q(\pwdata[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1370_ (.CLK(clknet_5_6__leaf_clk),
    .D(net207),
    .RESET_B(net49),
    .Q(\pwdata[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1371_ (.CLK(clknet_5_3__leaf_clk),
    .D(net140),
    .RESET_B(net44),
    .Q(\pwdata[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1372_ (.CLK(clknet_5_3__leaf_clk),
    .D(net143),
    .RESET_B(net44),
    .Q(\pwdata[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1373_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0147_),
    .RESET_B(net44),
    .Q(\pwdata[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1374_ (.CLK(clknet_5_2__leaf_clk),
    .D(net188),
    .RESET_B(net44),
    .Q(\pwdata[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1375_ (.CLK(clknet_5_0__leaf_clk),
    .D(net199),
    .RESET_B(eco_net_load_28),
    .Q(\pwdata[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1376_ (.CLK(clknet_5_5__leaf_clk),
    .D(net160),
    .RESET_B(net51),
    .Q(\pwdata[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1377_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0151_),
    .RESET_B(net66),
    .Q(\pwdata[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1378_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0152_),
    .RESET_B(net64),
    .Q(\pwdata[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1379_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0153_),
    .RESET_B(net64),
    .Q(\pwdata[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1380_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0154_),
    .RESET_B(net65),
    .Q(\pwdata[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1381_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0155_),
    .RESET_B(eco_net_load_30),
    .Q(\pwdata[14] ));
 sky130_fd_sc_hd__dfrtp_2 _1382_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0156_),
    .RESET_B(net71),
    .Q(\pwdata[15] ));
 sky130_fd_sc_hd__dfrtp_2 _1383_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0157_),
    .RESET_B(net71),
    .Q(\u_spi2apb.bit_count[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1384_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0158_),
    .RESET_B(net72),
    .Q(\u_spi2apb.bit_count[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1385_ (.CLK(clknet_5_22__leaf_clk),
    .D(_0159_),
    .RESET_B(net72),
    .Q(\u_spi2apb.bit_count[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1386_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0160_),
    .RESET_B(net73),
    .Q(\u_spi2apb.bit_count[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1387_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0161_),
    .RESET_B(net73),
    .Q(\u_spi2apb.bit_count[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1388_ (.CLK(clknet_5_28__leaf_clk),
    .D(net229),
    .RESET_B(net73),
    .Q(\u_spi2apb.bit_count[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1389_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0163_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1390_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0164_),
    .RESET_B(net73),
    .Q(\u_spi2apb.cmd[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1391_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0165_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1392_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0166_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1393_ (.CLK(clknet_5_21__leaf_clk),
    .D(_0167_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1394_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0168_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1395_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0169_),
    .RESET_B(net69),
    .Q(\u_spi2apb.cmd[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1396_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0170_),
    .RESET_B(net51),
    .Q(\u_spi2apb.data_shift[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1397_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0171_),
    .RESET_B(net49),
    .Q(\u_spi2apb.data_shift[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1398_ (.CLK(clknet_5_6__leaf_clk),
    .D(_0172_),
    .RESET_B(net49),
    .Q(\u_spi2apb.data_shift[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1399_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0173_),
    .RESET_B(eco_net_load_28),
    .Q(\u_spi2apb.data_shift[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1400_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0174_),
    .RESET_B(eco_net_load_28),
    .Q(\u_spi2apb.data_shift[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1401_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0175_),
    .RESET_B(net44),
    .Q(\u_spi2apb.data_shift[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1402_ (.CLK(clknet_5_2__leaf_clk),
    .D(_0176_),
    .RESET_B(eco_net_load_28),
    .Q(\u_spi2apb.data_shift[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1403_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0177_),
    .RESET_B(eco_net_load_28),
    .Q(\u_spi2apb.data_shift[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1404_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0178_),
    .RESET_B(net45),
    .Q(\u_spi2apb.data_shift[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1405_ (.CLK(clknet_5_5__leaf_clk),
    .D(_0179_),
    .RESET_B(net66),
    .Q(\u_spi2apb.data_shift[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1406_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0180_),
    .RESET_B(net64),
    .Q(\u_spi2apb.data_shift[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1407_ (.CLK(clknet_5_16__leaf_clk),
    .D(_0181_),
    .RESET_B(net64),
    .Q(\u_spi2apb.data_shift[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1408_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0182_),
    .RESET_B(eco_net_load_29),
    .Q(\u_spi2apb.data_shift[12] ));
 sky130_fd_sc_hd__dfrtp_2 _1409_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0183_),
    .RESET_B(eco_net_load_30),
    .Q(\u_spi2apb.data_shift[13] ));
 sky130_fd_sc_hd__dfrtp_2 _1410_ (.CLK(clknet_5_20__leaf_clk),
    .D(_0184_),
    .RESET_B(eco_net_load_30),
    .Q(\u_spi2apb.data_shift[14] ));
 sky130_fd_sc_hd__dfrtp_2 _1411_ (.CLK(clknet_5_23__leaf_clk),
    .D(_0185_),
    .RESET_B(net71),
    .Q(\u_spi2apb.cmd_err ));
 sky130_fd_sc_hd__dfrtp_2 _1412_ (.CLK(clknet_5_29__leaf_clk),
    .D(_0186_),
    .RESET_B(net72),
    .Q(\u_spi2apb.miso_ff ));
 sky130_fd_sc_hd__dfrtp_2 _1413_ (.CLK(clknet_5_19__leaf_clk),
    .D(_0187_),
    .RESET_B(net67),
    .Q(\u_spi2apb.apb_error ));
 sky130_fd_sc_hd__dfrtp_2 _1414_ (.CLK(clknet_5_22__leaf_clk),
    .D(net107),
    .RESET_B(eco_net_load_30),
    .Q(\u_spi2apb.apb_state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1415_ (.CLK(clknet_5_17__leaf_clk),
    .D(_0189_),
    .RESET_B(eco_net_load_30),
    .Q(\u_spi2apb.apb_state[1] ));
 sky130_fd_sc_hd__dfstp_2 _1416_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0005_),
    .SET_B(net75),
    .Q(\u_apb_uart_core.tx_done ));
 sky130_fd_sc_hd__dfrtp_2 _1417_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0006_),
    .RESET_B(net76),
    .Q(\u_apb_uart_core.u_uart_tx.state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1418_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0007_),
    .RESET_B(net81),
    .Q(\u_apb_uart_core.u_uart_tx.state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1419_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0008_),
    .RESET_B(net81),
    .Q(\u_apb_uart_core.u_uart_tx.state[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1420_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0009_),
    .RESET_B(net76),
    .Q(\u_apb_uart_core.u_uart_tx.state[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1421_ (.CLK(clknet_5_27__leaf_clk),
    .D(_0010_),
    .RESET_B(net81),
    .Q(\u_apb_uart_core.u_uart_tx.state[5] ));
 sky130_fd_sc_hd__dfstp_2 _1422_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0000_),
    .SET_B(net59),
    .Q(\u_apb_uart_core.u_uart_rx.state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1423_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0001_),
    .RESET_B(net60),
    .Q(\u_apb_uart_core.u_uart_rx.state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1424_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0002_),
    .RESET_B(net60),
    .Q(\u_apb_uart_core.u_uart_rx.state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1425_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0003_),
    .RESET_B(net59),
    .Q(\u_apb_uart_core.u_uart_rx.state[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1426_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0004_),
    .RESET_B(net60),
    .Q(\u_apb_uart_core.u_uart_rx.state[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1427_ (.CLK(clknet_5_28__leaf_clk),
    .D(net101),
    .RESET_B(net78),
    .Q(\u_spi2apb.u_mosi_sync.sync_ff ));
 sky130_fd_sc_hd__dfrtp_2 _1428_ (.CLK(clknet_5_25__leaf_clk),
    .D(net6),
    .RESET_B(net79),
    .Q(\u_spi2apb.u_mosi_sync.meta ));
 sky130_fd_sc_hd__dfrtp_2 _1429_ (.CLK(clknet_5_28__leaf_clk),
    .D(net100),
    .RESET_B(net78),
    .Q(\u_spi2apb.u_sclk_sync.sync_ff ));
 sky130_fd_sc_hd__dfrtp_2 _1430_ (.CLK(clknet_5_31__leaf_clk),
    .D(net5),
    .RESET_B(net82),
    .Q(\u_spi2apb.u_sclk_sync.meta ));
 sky130_fd_sc_hd__dfstp_2 _1431_ (.CLK(clknet_5_29__leaf_clk),
    .D(net102),
    .SET_B(net78),
    .Q(\u_spi2apb.u_cs_sync.sync_ff ));
 sky130_fd_sc_hd__dfstp_2 _1432_ (.CLK(clknet_5_29__leaf_clk),
    .D(net4),
    .SET_B(eco_net_load_31),
    .Q(\u_spi2apb.u_cs_sync.meta ));
 sky130_fd_sc_hd__dfrtp_2 _1433_ (.CLK(clknet_5_28__leaf_clk),
    .D(net103),
    .RESET_B(net78),
    .Q(\u_spi2apb.sclk_prev ));
 sky130_fd_sc_hd__dfrtp_2 _1434_ (.CLK(clknet_5_23__leaf_clk),
    .D(net105),
    .RESET_B(net71),
    .Q(\u_spi2apb.request ));
 sky130_fd_sc_hd__dfrtp_2 _1435_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0032_),
    .RESET_B(net59),
    .Q(\u_apb_uart_core.rx_valid ));
 sky130_fd_sc_hd__dfstp_2 _1436_ (.CLK(clknet_5_15__leaf_clk),
    .D(net17),
    .SET_B(net61),
    .Q(\u_apb_uart_core.u_uart_rx.reset_guard ));
 sky130_fd_sc_hd__dfrtp_2 _1437_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0016_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _1438_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0019_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _1439_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0020_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _1440_ (.CLK(clknet_5_0__leaf_clk),
    .D(_0021_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _1441_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0022_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _1442_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0023_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _1443_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0024_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _1444_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0025_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _1445_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0026_),
    .RESET_B(net46),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _1446_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0027_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _1447_ (.CLK(clknet_5_1__leaf_clk),
    .D(_0017_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _1448_ (.CLK(clknet_5_4__leaf_clk),
    .D(_0018_),
    .RESET_B(net51),
    .Q(\u_apb_uart_core.u_baud_gen.cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _1449_ (.CLK(clknet_5_15__leaf_clk),
    .D(_0012_),
    .RESET_B(net75),
    .Q(\u_apb_uart_core.irq ));
 sky130_fd_sc_hd__dfrtp_2 _1450_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0015_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.rx_done ));
 sky130_fd_sc_hd__dfrtp_2 _1451_ (.CLK(clknet_5_14__leaf_clk),
    .D(_0014_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.parity_err ));
 sky130_fd_sc_hd__dfrtp_2 _1452_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0011_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.u_apb_regs.frame_err ));
 sky130_fd_sc_hd__dfrtp_2 _1453_ (.CLK(clknet_5_12__leaf_clk),
    .D(_0013_),
    .RESET_B(net58),
    .Q(\u_apb_uart_core.u_apb_regs.overrun ));
 sky130_fd_sc_hd__dfrtp_2 _1454_ (.CLK(clknet_5_19__leaf_clk),
    .D(\u_apb_uart_core.u_apb_regs.soft_req ),
    .RESET_B(net67),
    .Q(\u_apb_uart_core.u_apb_regs.reset_hold ));
 sky130_fd_sc_hd__dfstp_2 _1455_ (.CLK(clknet_5_31__leaf_clk),
    .D(_0029_),
    .SET_B(net82),
    .Q(\u_apb_uart_core.u_cts_sync.sync_ff ));
 sky130_fd_sc_hd__dfstp_2 _1456_ (.CLK(clknet_5_31__leaf_clk),
    .D(_0028_),
    .SET_B(net81),
    .Q(\u_apb_uart_core.u_cts_sync.meta ));
 sky130_fd_sc_hd__dfstp_2 _1457_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0031_),
    .SET_B(net75),
    .Q(\u_apb_uart_core.u_rx_sync.sync_ff ));
 sky130_fd_sc_hd__dfstp_2 _1458_ (.CLK(clknet_5_26__leaf_clk),
    .D(_0030_),
    .SET_B(net75),
    .Q(\u_apb_uart_core.u_rx_sync.meta ));
 sky130_fd_sc_hd__buf_2 _1476_ (.A(\u_apb_uart_core.tx ),
    .X(uo_out[0]));
 sky130_fd_sc_hd__buf_2 _1477_ (.A(\u_apb_uart_core.rts_n ),
    .X(uo_out[1]));
 sky130_fd_sc_hd__buf_2 _1478_ (.A(\u_spi2apb.spi_miso ),
    .X(uo_out[2]));
 sky130_fd_sc_hd__buf_2 _1479_ (.A(\u_apb_uart_core.tx_done ),
    .X(uo_out[3]));
 sky130_fd_sc_hd__buf_2 _1480_ (.A(\u_apb_uart_core.rx_done ),
    .X(uo_out[4]));
 sky130_fd_sc_hd__buf_2 _1481_ (.A(\u_apb_uart_core.parity_err ),
    .X(uo_out[5]));
 sky130_fd_sc_hd__buf_2 _1482_ (.A(\u_apb_uart_core.irq ),
    .X(uo_out[6]));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_0_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_10_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_10_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_11_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_11_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_12_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_12_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_13_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_13_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_14_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_14_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_15_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_15_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_1_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_2_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_2_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_3_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_3_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_4_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_4_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_5_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_5_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_6_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_6_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_7_0_clk (.A(eco_net_clock_west),
    .X(clknet_4_7_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_8_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_8_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_9_0_clk (.A(eco_net_clock_east),
    .X(clknet_4_9_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_0__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_10__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_10__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_11__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_11__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_12__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_12__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_13__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_13__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_14__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_14__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_15__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_15__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_16__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_16__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_17__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_18__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_18__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_19__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_19__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_1__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_20__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_20__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_21__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_22__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_22__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_23__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_23__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_24__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_24__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_25__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_26__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_26__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_27__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_27__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_28__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_28__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_29__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_29__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_2__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_30__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_31__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_31__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_3__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_4__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_5__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_6__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_7__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_7__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_8__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_8__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_5_9__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload1 (.A(clknet_5_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload10 (.A(clknet_5_28__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload11 (.A(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload2 (.A(clknet_5_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload3 (.A(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload4 (.A(clknet_5_13__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload5 (.A(clknet_5_14__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload6 (.A(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload7 (.A(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload8 (.A(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload9 (.A(clknet_5_27__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 eco_clock_east (.A(clknet_0_clk),
    .X(eco_net_clock_east));
 sky130_fd_sc_hd__clkbuf_8 eco_clock_west (.A(clknet_0_clk),
    .X(eco_net_clock_west));
 sky130_fd_sc_hd__buf_2 eco_load_1 (.A(_0262_),
    .X(eco_net_load_1));
 sky130_fd_sc_hd__buf_2 eco_load_10 (.A(net16),
    .X(eco_net_load_10));
 sky130_fd_sc_hd__buf_2 eco_load_11 (.A(net17),
    .X(eco_net_load_11));
 sky130_fd_sc_hd__buf_2 eco_load_12 (.A(net19),
    .X(eco_net_load_12));
 sky130_fd_sc_hd__buf_2 eco_load_13 (.A(net21),
    .X(eco_net_load_13));
 sky130_fd_sc_hd__buf_2 eco_load_14 (.A(net22),
    .X(eco_net_load_14));
 sky130_fd_sc_hd__buf_2 eco_load_15 (.A(net26),
    .X(eco_net_load_15));
 sky130_fd_sc_hd__buf_2 eco_load_16 (.A(net28),
    .X(eco_net_load_16));
 sky130_fd_sc_hd__buf_2 eco_load_17 (.A(net30),
    .X(eco_net_load_17));
 sky130_fd_sc_hd__buf_2 eco_load_18 (.A(net32),
    .X(eco_net_load_18));
 sky130_fd_sc_hd__buf_2 eco_load_19 (.A(net33),
    .X(eco_net_load_19));
 sky130_fd_sc_hd__buf_2 eco_load_2 (.A(_0436_),
    .X(eco_net_load_2));
 sky130_fd_sc_hd__buf_2 eco_load_20 (.A(net35),
    .X(eco_net_load_20));
 sky130_fd_sc_hd__buf_2 eco_load_21 (.A(net36),
    .X(eco_net_load_21));
 sky130_fd_sc_hd__buf_2 eco_load_22 (.A(net37),
    .X(eco_net_load_22));
 sky130_fd_sc_hd__buf_2 eco_load_23 (.A(net39),
    .X(eco_net_load_23));
 sky130_fd_sc_hd__buf_2 eco_load_24 (.A(net40),
    .X(eco_net_load_24));
 sky130_fd_sc_hd__buf_2 eco_load_25 (.A(net41),
    .X(eco_net_load_25));
 sky130_fd_sc_hd__buf_2 eco_load_26 (.A(net42),
    .X(eco_net_load_26));
 sky130_fd_sc_hd__buf_2 eco_load_27 (.A(net43),
    .X(eco_net_load_27));
 sky130_fd_sc_hd__buf_2 eco_load_28 (.A(net44),
    .X(eco_net_load_28));
 sky130_fd_sc_hd__buf_2 eco_load_29 (.A(net65),
    .X(eco_net_load_29));
 sky130_fd_sc_hd__buf_2 eco_load_3 (.A(_0437_),
    .X(eco_net_load_3));
 sky130_fd_sc_hd__buf_2 eco_load_30 (.A(net71),
    .X(eco_net_load_30));
 sky130_fd_sc_hd__buf_2 eco_load_31 (.A(net78),
    .X(eco_net_load_31));
 sky130_fd_sc_hd__buf_2 eco_load_4 (.A(eco_net_nor_38),
    .X(eco_net_load_4));
 sky130_fd_sc_hd__buf_2 eco_load_5 (.A(\u_apb_uart_core.u_uart_rx.bit_idx[2] ),
    .X(eco_net_load_5));
 sky130_fd_sc_hd__buf_2 eco_load_6 (.A(net9),
    .X(eco_net_load_6));
 sky130_fd_sc_hd__buf_2 eco_load_7 (.A(net11),
    .X(eco_net_load_7));
 sky130_fd_sc_hd__buf_2 eco_load_8 (.A(net14),
    .X(eco_net_load_8));
 sky130_fd_sc_hd__buf_2 eco_load_9 (.A(net15),
    .X(eco_net_load_9));
 sky130_fd_sc_hd__buf_4 eco_nor_32 (.A(_0261_),
    .X(eco_net_nor_32));
 sky130_fd_sc_hd__buf_4 eco_nor_33 (.A(_0271_),
    .X(eco_net_nor_33));
 sky130_fd_sc_hd__buf_4 eco_nor_34 (.A(_0335_),
    .X(eco_net_nor_34));
 sky130_fd_sc_hd__buf_4 eco_nor_35 (.A(_0346_),
    .X(eco_net_nor_35));
 sky130_fd_sc_hd__buf_4 eco_nor_36 (.A(_0407_),
    .X(eco_net_nor_36));
 sky130_fd_sc_hd__buf_4 eco_nor_37 (.A(_0474_),
    .X(eco_net_nor_37));
 sky130_fd_sc_hd__buf_4 eco_nor_38 (.A(_0554_),
    .X(eco_net_nor_38));
 sky130_fd_sc_hd__buf_4 eco_nor_39 (.A(_0576_),
    .X(eco_net_nor_39));
 sky130_fd_sc_hd__buf_4 eco_nor_40 (.A(_0603_),
    .X(eco_net_nor_40));
 sky130_fd_sc_hd__buf_4 fanout10 (.A(_0411_),
    .X(net10));
 sky130_fd_sc_hd__buf_4 fanout11 (.A(_0345_),
    .X(net11));
 sky130_fd_sc_hd__buf_4 fanout12 (.A(_0345_),
    .X(net12));
 sky130_fd_sc_hd__buf_4 fanout14 (.A(eco_net_nor_33),
    .X(net14));
 sky130_fd_sc_hd__buf_4 fanout15 (.A(_0269_),
    .X(net15));
 sky130_fd_sc_hd__buf_4 fanout16 (.A(_0547_),
    .X(net16));
 sky130_fd_sc_hd__buf_4 fanout17 (.A(\u_apb_uart_core.soft_rst ),
    .X(net17));
 sky130_fd_sc_hd__buf_4 fanout18 (.A(\u_apb_uart_core.soft_rst ),
    .X(net18));
 sky130_fd_sc_hd__buf_4 fanout19 (.A(_0402_),
    .X(net19));
 sky130_fd_sc_hd__buf_4 fanout20 (.A(_0402_),
    .X(net20));
 sky130_fd_sc_hd__buf_4 fanout21 (.A(net25),
    .X(net21));
 sky130_fd_sc_hd__buf_4 fanout22 (.A(net25),
    .X(net22));
 sky130_fd_sc_hd__buf_4 fanout23 (.A(net25),
    .X(net23));
 sky130_fd_sc_hd__buf_4 fanout25 (.A(_0228_),
    .X(net25));
 sky130_fd_sc_hd__buf_4 fanout26 (.A(_0611_),
    .X(net26));
 sky130_fd_sc_hd__buf_4 fanout27 (.A(_0611_),
    .X(net27));
 sky130_fd_sc_hd__buf_4 fanout28 (.A(_0610_),
    .X(net28));
 sky130_fd_sc_hd__buf_4 fanout29 (.A(_0610_),
    .X(net29));
 sky130_fd_sc_hd__buf_4 fanout30 (.A(_0282_),
    .X(net30));
 sky130_fd_sc_hd__buf_4 fanout32 (.A(_0406_),
    .X(net32));
 sky130_fd_sc_hd__buf_4 fanout33 (.A(_0440_),
    .X(net33));
 sky130_fd_sc_hd__buf_4 fanout34 (.A(_0440_),
    .X(net34));
 sky130_fd_sc_hd__buf_4 fanout35 (.A(_0273_),
    .X(net35));
 sky130_fd_sc_hd__buf_4 fanout36 (.A(_0241_),
    .X(net36));
 sky130_fd_sc_hd__buf_4 fanout37 (.A(net38),
    .X(net37));
 sky130_fd_sc_hd__buf_4 fanout38 (.A(_0215_),
    .X(net38));
 sky130_fd_sc_hd__buf_4 fanout39 (.A(_0215_),
    .X(net39));
 sky130_fd_sc_hd__buf_4 fanout40 (.A(\u_apb_uart_core.u_rx_sync.sync_ff ),
    .X(net40));
 sky130_fd_sc_hd__buf_4 fanout41 (.A(\u_apb_uart_core.u_uart_rx.bit_idx[1] ),
    .X(net41));
 sky130_fd_sc_hd__buf_4 fanout42 (.A(\u_apb_uart_core.u_uart_rx.bit_idx[0] ),
    .X(net42));
 sky130_fd_sc_hd__buf_4 fanout43 (.A(\u_apb_uart_core.rx_dis ),
    .X(net43));
 sky130_fd_sc_hd__buf_4 fanout44 (.A(net47),
    .X(net44));
 sky130_fd_sc_hd__buf_4 fanout45 (.A(net62),
    .X(net45));
 sky130_fd_sc_hd__buf_4 fanout47 (.A(net62),
    .X(net47));
 sky130_fd_sc_hd__buf_4 fanout48 (.A(net50),
    .X(net48));
 sky130_fd_sc_hd__buf_4 fanout50 (.A(net62),
    .X(net50));
 sky130_fd_sc_hd__buf_4 fanout52 (.A(net61),
    .X(net52));
 sky130_fd_sc_hd__buf_4 fanout54 (.A(net61),
    .X(net54));
 sky130_fd_sc_hd__buf_4 fanout55 (.A(net61),
    .X(net55));
 sky130_fd_sc_hd__buf_4 fanout57 (.A(net60),
    .X(net57));
 sky130_fd_sc_hd__buf_4 fanout59 (.A(net61),
    .X(net59));
 sky130_fd_sc_hd__buf_4 fanout61 (.A(net62),
    .X(net61));
 sky130_fd_sc_hd__buf_4 fanout62 (.A(net83),
    .X(net62));
 sky130_fd_sc_hd__buf_4 fanout63 (.A(net66),
    .X(net63));
 sky130_fd_sc_hd__buf_4 fanout65 (.A(net66),
    .X(net65));
 sky130_fd_sc_hd__buf_4 fanout66 (.A(net67),
    .X(net66));
 sky130_fd_sc_hd__buf_4 fanout67 (.A(net83),
    .X(net67));
 sky130_fd_sc_hd__buf_4 fanout68 (.A(net71),
    .X(net68));
 sky130_fd_sc_hd__buf_4 fanout70 (.A(net73),
    .X(net70));
 sky130_fd_sc_hd__buf_4 fanout72 (.A(net83),
    .X(net72));
 sky130_fd_sc_hd__buf_4 fanout74 (.A(net77),
    .X(net74));
 sky130_fd_sc_hd__buf_4 fanout76 (.A(net77),
    .X(net76));
 sky130_fd_sc_hd__buf_4 fanout77 (.A(net83),
    .X(net77));
 sky130_fd_sc_hd__buf_4 fanout78 (.A(net79),
    .X(net78));
 sky130_fd_sc_hd__buf_4 fanout79 (.A(net82),
    .X(net79));
 sky130_fd_sc_hd__buf_4 fanout80 (.A(net82),
    .X(net80));
 sky130_fd_sc_hd__buf_4 fanout82 (.A(net83),
    .X(net82));
 sky130_fd_sc_hd__buf_4 fanout83 (.A(net1),
    .X(net83));
 sky130_fd_sc_hd__buf_4 fanout9 (.A(_0411_),
    .X(net9));
 sky130_fd_sc_hd__dlygate4sd3_1 hold100 (.A(\u_spi2apb.u_sclk_sync.meta ),
    .X(net100));
 sky130_fd_sc_hd__dlygate4sd3_1 hold101 (.A(\u_spi2apb.u_mosi_sync.meta ),
    .X(net101));
 sky130_fd_sc_hd__dlygate4sd3_1 hold102 (.A(\u_spi2apb.u_cs_sync.meta ),
    .X(net102));
 sky130_fd_sc_hd__dlygate4sd3_1 hold103 (.A(\u_spi2apb.u_sclk_sync.sync_ff ),
    .X(net103));
 sky130_fd_sc_hd__dlygate4sd3_1 hold104 (.A(\u_spi2apb.cmd[7] ),
    .X(net104));
 sky130_fd_sc_hd__dlygate4sd3_1 hold105 (.A(_0033_),
    .X(net105));
 sky130_fd_sc_hd__dlygate4sd3_1 hold106 (.A(\u_spi2apb.apb_state[1] ),
    .X(net106));
 sky130_fd_sc_hd__dlygate4sd3_1 hold107 (.A(_0188_),
    .X(net107));
 sky130_fd_sc_hd__dlygate4sd3_1 hold108 (.A(\pwdata[10] ),
    .X(net108));
 sky130_fd_sc_hd__dlygate4sd3_1 hold109 (.A(_0079_),
    .X(net109));
 sky130_fd_sc_hd__dlygate4sd3_1 hold110 (.A(\pwdata[11] ),
    .X(net110));
 sky130_fd_sc_hd__dlygate4sd3_1 hold111 (.A(_0080_),
    .X(net111));
 sky130_fd_sc_hd__dlygate4sd3_1 hold112 (.A(\pwdata[13] ),
    .X(net112));
 sky130_fd_sc_hd__dlygate4sd3_1 hold113 (.A(_0082_),
    .X(net113));
 sky130_fd_sc_hd__dlygate4sd3_1 hold114 (.A(\u_spi2apb.cmd[2] ),
    .X(net114));
 sky130_fd_sc_hd__dlygate4sd3_1 hold115 (.A(_0052_),
    .X(net115));
 sky130_fd_sc_hd__dlygate4sd3_1 hold116 (.A(\pwdata[15] ),
    .X(net116));
 sky130_fd_sc_hd__dlygate4sd3_1 hold117 (.A(_0084_),
    .X(net117));
 sky130_fd_sc_hd__dlygate4sd3_1 hold118 (.A(\u_spi2apb.data_shift[0] ),
    .X(net118));
 sky130_fd_sc_hd__dlygate4sd3_1 hold119 (.A(_0142_),
    .X(net119));
 sky130_fd_sc_hd__dlygate4sd3_1 hold120 (.A(\u_spi2apb.cmd[3] ),
    .X(net120));
 sky130_fd_sc_hd__dlygate4sd3_1 hold121 (.A(_0053_),
    .X(net121));
 sky130_fd_sc_hd__dlygate4sd3_1 hold122 (.A(\u_spi2apb.data_shift[12] ),
    .X(net122));
 sky130_fd_sc_hd__dlygate4sd3_1 hold123 (.A(\pwdata[14] ),
    .X(net123));
 sky130_fd_sc_hd__dlygate4sd3_1 hold124 (.A(_0083_),
    .X(net124));
 sky130_fd_sc_hd__dlygate4sd3_1 hold125 (.A(\u_spi2apb.cmd[1] ),
    .X(net125));
 sky130_fd_sc_hd__dlygate4sd3_1 hold126 (.A(\pwdata[12] ),
    .X(net126));
 sky130_fd_sc_hd__dlygate4sd3_1 hold127 (.A(_0081_),
    .X(net127));
 sky130_fd_sc_hd__dlygate4sd3_1 hold128 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[5] ),
    .X(net128));
 sky130_fd_sc_hd__dlygate4sd3_1 hold129 (.A(_0135_),
    .X(net129));
 sky130_fd_sc_hd__dlygate4sd3_1 hold130 (.A(\u_spi2apb.data_shift[11] ),
    .X(net130));
 sky130_fd_sc_hd__dlygate4sd3_1 hold131 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[3] ),
    .X(net131));
 sky130_fd_sc_hd__dlygate4sd3_1 hold132 (.A(\u_spi2apb.read_data[7] ),
    .X(net132));
 sky130_fd_sc_hd__dlygate4sd3_1 hold133 (.A(\u_spi2apb.read_data[15] ),
    .X(net133));
 sky130_fd_sc_hd__dlygate4sd3_1 hold134 (.A(_0049_),
    .X(net134));
 sky130_fd_sc_hd__dlygate4sd3_1 hold135 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[4] ),
    .X(net135));
 sky130_fd_sc_hd__dlygate4sd3_1 hold136 (.A(\u_apb_uart_core.rx_parity_err ),
    .X(net136));
 sky130_fd_sc_hd__dlygate4sd3_1 hold137 (.A(\u_apb_uart_core.div_int[9] ),
    .X(net137));
 sky130_fd_sc_hd__dlygate4sd3_1 hold138 (.A(_0043_),
    .X(net138));
 sky130_fd_sc_hd__dlygate4sd3_1 hold139 (.A(\u_spi2apb.data_shift[3] ),
    .X(net139));
 sky130_fd_sc_hd__dlygate4sd3_1 hold140 (.A(_0145_),
    .X(net140));
 sky130_fd_sc_hd__dlygate4sd3_1 hold141 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[2] ),
    .X(net141));
 sky130_fd_sc_hd__dlygate4sd3_1 hold142 (.A(\u_spi2apb.data_shift[4] ),
    .X(net142));
 sky130_fd_sc_hd__dlygate4sd3_1 hold143 (.A(_0146_),
    .X(net143));
 sky130_fd_sc_hd__dlygate4sd3_1 hold144 (.A(\u_spi2apb.read_data[1] ),
    .X(net144));
 sky130_fd_sc_hd__dlygate4sd3_1 hold145 (.A(\u_spi2apb.read_data[5] ),
    .X(net145));
 sky130_fd_sc_hd__dlygate4sd3_1 hold146 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[1] ),
    .X(net146));
 sky130_fd_sc_hd__dlygate4sd3_1 hold147 (.A(\u_spi2apb.read_data[0] ),
    .X(net147));
 sky130_fd_sc_hd__dlygate4sd3_1 hold148 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[6] ),
    .X(net148));
 sky130_fd_sc_hd__dlygate4sd3_1 hold149 (.A(\u_spi2apb.read_data[3] ),
    .X(net149));
 sky130_fd_sc_hd__dlygate4sd3_1 hold150 (.A(\u_spi2apb.read_data[6] ),
    .X(net150));
 sky130_fd_sc_hd__dlygate4sd3_1 hold151 (.A(\u_spi2apb.read_data[8] ),
    .X(net151));
 sky130_fd_sc_hd__dlygate4sd3_1 hold152 (.A(_0042_),
    .X(net152));
 sky130_fd_sc_hd__dlygate4sd3_1 hold153 (.A(\u_spi2apb.read_data[2] ),
    .X(net153));
 sky130_fd_sc_hd__dlygate4sd3_1 hold154 (.A(\u_spi2apb.data_shift[13] ),
    .X(net154));
 sky130_fd_sc_hd__dlygate4sd3_1 hold155 (.A(\u_spi2apb.data_shift[14] ),
    .X(net155));
 sky130_fd_sc_hd__dlygate4sd3_1 hold156 (.A(\u_spi2apb.read_data[10] ),
    .X(net156));
 sky130_fd_sc_hd__dlygate4sd3_1 hold157 (.A(_0044_),
    .X(net157));
 sky130_fd_sc_hd__dlygate4sd3_1 hold158 (.A(\u_spi2apb.data_shift[9] ),
    .X(net158));
 sky130_fd_sc_hd__dlygate4sd3_1 hold159 (.A(\pwdata[9] ),
    .X(net159));
 sky130_fd_sc_hd__dlygate4sd3_1 hold160 (.A(_0150_),
    .X(net160));
 sky130_fd_sc_hd__dlygate4sd3_1 hold161 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[7] ),
    .X(net161));
 sky130_fd_sc_hd__dlygate4sd3_1 hold162 (.A(\u_apb_uart_core.u_baud_gen.acc[3] ),
    .X(net162));
 sky130_fd_sc_hd__dlygate4sd3_1 hold163 (.A(\u_apb_uart_core.u_uart_tx.state[2] ),
    .X(net163));
 sky130_fd_sc_hd__dlygate4sd3_1 hold164 (.A(\u_spi2apb.read_data[4] ),
    .X(net164));
 sky130_fd_sc_hd__dlygate4sd3_1 hold165 (.A(\u_spi2apb.read_data[14] ),
    .X(net165));
 sky130_fd_sc_hd__dlygate4sd3_1 hold166 (.A(_0048_),
    .X(net166));
 sky130_fd_sc_hd__dlygate4sd3_1 hold167 (.A(\u_spi2apb.read_data[11] ),
    .X(net167));
 sky130_fd_sc_hd__dlygate4sd3_1 hold168 (.A(_0045_),
    .X(net168));
 sky130_fd_sc_hd__dlygate4sd3_1 hold169 (.A(\u_apb_uart_core.u_uart_tx.shift_reg[0] ),
    .X(net169));
 sky130_fd_sc_hd__dlygate4sd3_1 hold170 (.A(\u_apb_uart_core.tx_data[7] ),
    .X(net170));
 sky130_fd_sc_hd__dlygate4sd3_1 hold171 (.A(_0061_),
    .X(net171));
 sky130_fd_sc_hd__dlygate4sd3_1 hold172 (.A(\u_spi2apb.apb_state[0] ),
    .X(net172));
 sky130_fd_sc_hd__dlygate4sd3_1 hold173 (.A(\u_spi2apb.data_shift[10] ),
    .X(net173));
 sky130_fd_sc_hd__dlygate4sd3_1 hold174 (.A(\u_apb_uart_core.rx_data[3] ),
    .X(net174));
 sky130_fd_sc_hd__dlygate4sd3_1 hold175 (.A(\u_apb_uart_core.u_apb_regs.ier[0] ),
    .X(net175));
 sky130_fd_sc_hd__dlygate4sd3_1 hold176 (.A(_0085_),
    .X(net176));
 sky130_fd_sc_hd__dlygate4sd3_1 hold177 (.A(\u_apb_uart_core.rx_data[2] ),
    .X(net177));
 sky130_fd_sc_hd__dlygate4sd3_1 hold178 (.A(\u_apb_uart_core.rx_data[0] ),
    .X(net178));
 sky130_fd_sc_hd__dlygate4sd3_1 hold179 (.A(\u_apb_uart_core.rx_frame_err ),
    .X(net179));
 sky130_fd_sc_hd__dlygate4sd3_1 hold180 (.A(_0101_),
    .X(net180));
 sky130_fd_sc_hd__dlygate4sd3_1 hold181 (.A(\u_apb_uart_core.rx_data[6] ),
    .X(net181));
 sky130_fd_sc_hd__dlygate4sd3_1 hold182 (.A(\u_spi2apb.read_data[13] ),
    .X(net182));
 sky130_fd_sc_hd__dlygate4sd3_1 hold183 (.A(_0047_),
    .X(net183));
 sky130_fd_sc_hd__dlygate4sd3_1 hold184 (.A(\u_apb_uart_core.rx_data[7] ),
    .X(net184));
 sky130_fd_sc_hd__dlygate4sd3_1 hold185 (.A(\u_apb_uart_core.u_apb_regs.ier[1] ),
    .X(net185));
 sky130_fd_sc_hd__dlygate4sd3_1 hold186 (.A(_0086_),
    .X(net186));
 sky130_fd_sc_hd__dlygate4sd3_1 hold187 (.A(\u_spi2apb.data_shift[6] ),
    .X(net187));
 sky130_fd_sc_hd__dlygate4sd3_1 hold188 (.A(_0148_),
    .X(net188));
 sky130_fd_sc_hd__dlygate4sd3_1 hold189 (.A(\u_apb_uart_core.rx_data[5] ),
    .X(net189));
 sky130_fd_sc_hd__dlygate4sd3_1 hold190 (.A(\u_apb_uart_core.rx_data[4] ),
    .X(net190));
 sky130_fd_sc_hd__dlygate4sd3_1 hold191 (.A(\u_apb_uart_core.u_apb_regs.ier[2] ),
    .X(net191));
 sky130_fd_sc_hd__dlygate4sd3_1 hold192 (.A(_0087_),
    .X(net192));
 sky130_fd_sc_hd__dlygate4sd3_1 hold193 (.A(\u_apb_uart_core.u_uart_tx.state[1] ),
    .X(net193));
 sky130_fd_sc_hd__dlygate4sd3_1 hold194 (.A(\u_apb_uart_core.rx_data[1] ),
    .X(net194));
 sky130_fd_sc_hd__dlygate4sd3_1 hold195 (.A(\u_spi2apb.data_shift[1] ),
    .X(net195));
 sky130_fd_sc_hd__dlygate4sd3_1 hold196 (.A(_0143_),
    .X(net196));
 sky130_fd_sc_hd__dlygate4sd3_1 hold197 (.A(\u_apb_uart_core.u_baud_gen.cnt[4] ),
    .X(net197));
 sky130_fd_sc_hd__dlygate4sd3_1 hold198 (.A(\u_spi2apb.data_shift[7] ),
    .X(net198));
 sky130_fd_sc_hd__dlygate4sd3_1 hold199 (.A(_0149_),
    .X(net199));
 sky130_fd_sc_hd__dlygate4sd3_1 hold200 (.A(\u_apb_uart_core.u_baud_gen.cnt[7] ),
    .X(net200));
 sky130_fd_sc_hd__dlygate4sd3_1 hold201 (.A(\u_spi2apb.data_shift[5] ),
    .X(net201));
 sky130_fd_sc_hd__dlygate4sd3_1 hold202 (.A(\u_apb_uart_core.u_baud_gen.acc[2] ),
    .X(net202));
 sky130_fd_sc_hd__dlygate4sd3_1 hold203 (.A(\u_apb_uart_core.rx_dis ),
    .X(net203));
 sky130_fd_sc_hd__dlygate4sd3_1 hold204 (.A(_0068_),
    .X(net204));
 sky130_fd_sc_hd__dlygate4sd3_1 hold205 (.A(\u_apb_uart_core.u_uart_rx.state[0] ),
    .X(net205));
 sky130_fd_sc_hd__dlygate4sd3_1 hold206 (.A(\u_spi2apb.data_shift[2] ),
    .X(net206));
 sky130_fd_sc_hd__dlygate4sd3_1 hold207 (.A(_0144_),
    .X(net207));
 sky130_fd_sc_hd__dlygate4sd3_1 hold208 (.A(\u_spi2apb.read_data[12] ),
    .X(net208));
 sky130_fd_sc_hd__dlygate4sd3_1 hold209 (.A(\u_spi2apb.u_mosi_sync.sync_ff ),
    .X(net209));
 sky130_fd_sc_hd__dlygate4sd3_1 hold210 (.A(\u_apb_uart_core.u_uart_rx.parity_acc ),
    .X(net210));
 sky130_fd_sc_hd__dlygate4sd3_1 hold211 (.A(\u_apb_uart_core.tx_dis ),
    .X(net211));
 sky130_fd_sc_hd__dlygate4sd3_1 hold212 (.A(_0067_),
    .X(net212));
 sky130_fd_sc_hd__dlygate4sd3_1 hold213 (.A(\u_spi2apb.miso_ff ),
    .X(net213));
 sky130_fd_sc_hd__dlygate4sd3_1 hold214 (.A(\pwdata[5] ),
    .X(net214));
 sky130_fd_sc_hd__dlygate4sd3_1 hold215 (.A(_0059_),
    .X(net215));
 sky130_fd_sc_hd__dlygate4sd3_1 hold216 (.A(\pwdata[0] ),
    .X(net216));
 sky130_fd_sc_hd__dlygate4sd3_1 hold217 (.A(_0141_),
    .X(net217));
 sky130_fd_sc_hd__dlygate4sd3_1 hold218 (.A(\pwdata[1] ),
    .X(net218));
 sky130_fd_sc_hd__dlygate4sd3_1 hold219 (.A(_0055_),
    .X(net219));
 sky130_fd_sc_hd__dlygate4sd3_1 hold220 (.A(\u_apb_uart_core.stop_bits ),
    .X(net220));
 sky130_fd_sc_hd__dlygate4sd3_1 hold221 (.A(_0064_),
    .X(net221));
 sky130_fd_sc_hd__dlygate4sd3_1 hold222 (.A(\pwdata[8] ),
    .X(net222));
 sky130_fd_sc_hd__dlygate4sd3_1 hold223 (.A(_0077_),
    .X(net223));
 sky130_fd_sc_hd__dlygate4sd3_1 hold224 (.A(\u_spi2apb.apb_error ),
    .X(net224));
 sky130_fd_sc_hd__dlygate4sd3_1 hold225 (.A(\u_apb_uart_core.u_baud_gen.acc[1] ),
    .X(net225));
 sky130_fd_sc_hd__dlygate4sd3_1 hold226 (.A(\pwdata[4] ),
    .X(net226));
 sky130_fd_sc_hd__dlygate4sd3_1 hold227 (.A(_0058_),
    .X(net227));
 sky130_fd_sc_hd__dlygate4sd3_1 hold228 (.A(\u_spi2apb.u_cs_sync.sync_ff ),
    .X(net228));
 sky130_fd_sc_hd__dlygate4sd3_1 hold229 (.A(_0162_),
    .X(net229));
 sky130_fd_sc_hd__dlygate4sd3_1 hold230 (.A(\u_apb_uart_core.parity_en ),
    .X(net230));
 sky130_fd_sc_hd__dlygate4sd3_1 hold231 (.A(\pwdata[3] ),
    .X(net231));
 sky130_fd_sc_hd__dlygate4sd3_1 hold232 (.A(_0057_),
    .X(net232));
 sky130_fd_sc_hd__dlygate4sd3_1 hold233 (.A(\u_apb_uart_core.rx_valid ),
    .X(net233));
 sky130_fd_sc_hd__dlygate4sd3_1 hold234 (.A(\pwdata[7] ),
    .X(net234));
 sky130_fd_sc_hd__dlygate4sd3_1 hold235 (.A(_0076_),
    .X(net235));
 sky130_fd_sc_hd__dlygate4sd3_1 hold236 (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[1] ),
    .X(net236));
 sky130_fd_sc_hd__dlygate4sd3_1 hold237 (.A(\u_spi2apb.data_shift[8] ),
    .X(net237));
 sky130_fd_sc_hd__dlygate4sd3_1 hold238 (.A(\pwdata[2] ),
    .X(net238));
 sky130_fd_sc_hd__dlygate4sd3_1 hold239 (.A(_0056_),
    .X(net239));
 sky130_fd_sc_hd__dlygate4sd3_1 hold240 (.A(\u_spi2apb.u_cs_sync.sync_ff ),
    .X(net240));
 sky130_fd_sc_hd__dlygate4sd3_1 hold241 (.A(\u_spi2apb.data_shift[0] ),
    .X(net241));
 sky130_fd_sc_hd__dlygate4sd3_1 hold242 (.A(\u_spi2apb.data_shift[9] ),
    .X(net242));
 sky130_fd_sc_hd__dlygate4sd3_1 hold243 (.A(\u_apb_uart_core.tx_data[6] ),
    .X(net243));
 sky130_fd_sc_hd__dlygate4sd3_1 hold244 (.A(_0060_),
    .X(net244));
 sky130_fd_sc_hd__dlygate4sd3_1 hold245 (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[2] ),
    .X(net245));
 sky130_fd_sc_hd__dlygate4sd3_1 hold246 (.A(\u_spi2apb.cmd[6] ),
    .X(net246));
 sky130_fd_sc_hd__dlygate4sd3_1 hold247 (.A(\u_apb_uart_core.u_uart_rx.bit_idx[3] ),
    .X(net247));
 sky130_fd_sc_hd__dlygate4sd3_1 hold248 (.A(\u_apb_uart_core.div_int[2] ),
    .X(net248));
 sky130_fd_sc_hd__dlygate4sd3_1 hold249 (.A(\u_apb_uart_core.u_uart_tx.bit_idx[2] ),
    .X(net249));
 sky130_fd_sc_hd__dlygate4sd3_1 hold250 (.A(\u_apb_uart_core.u_uart_rx.state[4] ),
    .X(net250));
 sky130_fd_sc_hd__dlygate4sd3_1 hold251 (.A(\u_apb_uart_core.div_int[3] ),
    .X(net251));
 sky130_fd_sc_hd__dlygate4sd3_1 hold252 (.A(\u_apb_uart_core.u_uart_tx.stop_idx ),
    .X(net252));
 sky130_fd_sc_hd__dlygate4sd3_1 hold253 (.A(\u_apb_uart_core.div_int[1] ),
    .X(net253));
 sky130_fd_sc_hd__dlygate4sd3_1 hold254 (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[0] ),
    .X(net254));
 sky130_fd_sc_hd__dlygate4sd3_1 hold255 (.A(\u_apb_uart_core.u_uart_tx.bit_idx[3] ),
    .X(net255));
 sky130_fd_sc_hd__dlygate4sd3_1 hold256 (.A(\u_apb_uart_core.div_int[5] ),
    .X(net256));
 sky130_fd_sc_hd__dlygate4sd3_1 hold257 (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[3] ),
    .X(net257));
 sky130_fd_sc_hd__dlygate4sd3_1 hold258 (.A(\u_apb_uart_core.u_uart_tx.tick_cnt[3] ),
    .X(net258));
 sky130_fd_sc_hd__dlygate4sd3_1 hold259 (.A(\u_apb_uart_core.u_uart_tx.parity_bit ),
    .X(net259));
 sky130_fd_sc_hd__dlygate4sd3_1 hold260 (.A(\pwdata[6] ),
    .X(net260));
 sky130_fd_sc_hd__dlygate4sd3_1 hold261 (.A(_0075_),
    .X(net261));
 sky130_fd_sc_hd__dlygate4sd3_1 hold262 (.A(\u_apb_uart_core.tx_data[0] ),
    .X(net262));
 sky130_fd_sc_hd__dlygate4sd3_1 hold263 (.A(_0054_),
    .X(net263));
 sky130_fd_sc_hd__dlygate4sd3_1 hold264 (.A(\u_apb_uart_core.u_uart_rx.stop_idx ),
    .X(net264));
 sky130_fd_sc_hd__dlygate4sd3_1 hold265 (.A(\u_spi2apb.bit_count[2] ),
    .X(net265));
 sky130_fd_sc_hd__dlygate4sd3_1 hold266 (.A(\u_apb_uart_core.u_baud_gen.acc[0] ),
    .X(net266));
 sky130_fd_sc_hd__dlygate4sd3_1 hold267 (.A(\paddr[2] ),
    .X(net267));
 sky130_fd_sc_hd__dlygate4sd3_1 hold268 (.A(\u_apb_uart_core.u_uart_rx.tick_cnt[2] ),
    .X(net268));
 sky130_fd_sc_hd__dlygate4sd3_1 hold269 (.A(\u_spi2apb.cmd_err ),
    .X(net269));
 sky130_fd_sc_hd__dlygate4sd3_1 hold270 (.A(\pwdata[4] ),
    .X(net270));
 sky130_fd_sc_hd__dlygate4sd3_1 hold271 (.A(\u_apb_uart_core.tx_dis ),
    .X(net271));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(rst_n),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(ui_in[0]),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(ui_in[1]),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input4 (.A(ui_in[2]),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input5 (.A(ui_in[3]),
    .X(net5));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input6 (.A(ui_in[4]),
    .X(net6));
 sky130_fd_sc_hd__buf_4 load_slew24 (.A(net23),
    .X(net24));
 sky130_fd_sc_hd__clkbuf_4 load_slew46 (.A(net45),
    .X(net46));
 sky130_fd_sc_hd__clkbuf_4 load_slew49 (.A(net48),
    .X(net49));
 sky130_fd_sc_hd__buf_2 load_slew53 (.A(net52),
    .X(net53));
 sky130_fd_sc_hd__clkbuf_4 load_slew56 (.A(net55),
    .X(net56));
 sky130_fd_sc_hd__clkbuf_4 load_slew58 (.A(net57),
    .X(net58));
 sky130_fd_sc_hd__buf_2 load_slew60 (.A(net59),
    .X(net60));
 sky130_fd_sc_hd__clkbuf_4 load_slew64 (.A(net63),
    .X(net64));
 sky130_fd_sc_hd__clkbuf_4 load_slew69 (.A(net68),
    .X(net69));
 sky130_fd_sc_hd__clkbuf_2 load_slew73 (.A(net72),
    .X(net73));
 sky130_fd_sc_hd__clkbuf_4 load_slew75 (.A(net74),
    .X(net75));
 sky130_fd_sc_hd__clkbuf_2 load_slew81 (.A(net80),
    .X(net81));
 sky130_fd_sc_hd__buf_1 max_cap13 (.A(eco_net_nor_34),
    .X(net13));
 sky130_fd_sc_hd__clkbuf_4 max_cap31 (.A(_0432_),
    .X(net31));
 sky130_fd_sc_hd__buf_1 max_cap7 (.A(net8),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_2 max_cap8 (.A(_0494_),
    .X(net8));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart (.LO(net));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_84 (.LO(net84));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_85 (.LO(net85));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_86 (.LO(net86));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_87 (.LO(net87));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_88 (.LO(net88));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_89 (.LO(net89));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_90 (.LO(net90));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_91 (.LO(net91));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_92 (.LO(net92));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_93 (.LO(net93));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_94 (.LO(net94));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_95 (.LO(net95));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_96 (.LO(net96));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_97 (.LO(net97));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_98 (.LO(net98));
 sky130_fd_sc_hd__conb_1 tt_um_hust_apb_uart_99 (.LO(net99));
 sky130_fd_sc_hd__clkbuf_4 wire51 (.A(net50),
    .X(net51));
 sky130_fd_sc_hd__clkbuf_4 wire71 (.A(net70),
    .X(net71));
 assign uio_oe[0] = net;
 assign uio_oe[1] = net84;
 assign uio_oe[2] = net85;
 assign uio_oe[3] = net86;
 assign uio_oe[4] = net87;
 assign uio_oe[5] = net88;
 assign uio_oe[6] = net89;
 assign uio_oe[7] = net90;
 assign uio_out[0] = net91;
 assign uio_out[1] = net92;
 assign uio_out[2] = net93;
 assign uio_out[3] = net94;
 assign uio_out[4] = net95;
 assign uio_out[5] = net96;
 assign uio_out[6] = net97;
 assign uio_out[7] = net98;
 assign uo_out[7] = net99;
endmodule
