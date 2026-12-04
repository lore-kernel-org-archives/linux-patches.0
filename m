Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379035;
	b=Q29Ms+EuIEwEwbc2qG/L8xTqgKoUcP9CtU6FL2yx00BJvGUeFvFuhOewyWtiVSv899E7
	 rbjvCyKrJCmTckHjxLbaqSB0np2QkE/lisgAXgO5awXhkZnarO1KgdG7KTerTnEPBi9dr
	 o+ZQK8OJhqttxNSyb25kkdhOKcwROGwDPRIiE09sPgJ19bgKdVmKrRCmbeRlz/je/22lE
	 Lsa5hNwwwpmVSbkRlIQLvcIty+Wg9dYukSN/t/UdorTXxSr3XUtY/sY0LWxMg/SgPGfQl
	 Gc47HtEymdu78WzNk/+RbeObvpQTlSA3VDkpkKxGDwPYbCFR6vHfOSV9XsEzrSMnDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=h55jk0Ji4yLIyfx7owS5veGCW2K4VZKq6erKBajpeGM=;
	b=2zs9IQyuj3MYiB77o/NAkBsQhYU7qKzeAv0LDPMxhTdK8+pfdtbYaRcoVagyoPslHwRR
	 XRGfl/cMoeodxzKzIxzj7p4JBXjvObh+o5OAxYZFa1DslAiy0W3zCMGMs0wcJIbXkKyrg
	 rjYert8k/DMsZiL5a/anFm8/DLuDSyNwsPzTTR2sv2taF8jMoChCQehU+Hcvm6ruiuxpL
	 GRc48W/sCjhkaVZcjMkPho/YNdQPI4yxz2h7aObxNTXFOLKHZ/4JmswFWId5y7+ypfME2
	 +ZI2+pyGirP9ngaK+cC+Fg0pM7klUFD3fE4Cq/9zyG6TXIyhz94nPRX8+LDMsaJ2PdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hTgoKxx7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B8606A322;
	Fri,  4 Dec 2026 10:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hTgoKxx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56CCB1F000C2;
	Fri,  4 Dec 2026 10:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379034;
	bh=h55jk0Ji4yLIyfx7owS5veGCW2K4VZKq6erKBajpeGM=;
	h=From:To:Cc:Subject:Date;
	b=hTgoKxx7HEG7JOrSqMuXm76jtxIq1mRZ82Hpvyhx2S7RQIi50l1Br3d6UtYQOrQHR
	 4PyKSLnQrzhprQ5kDWu3CWxjp7900zAbc8VVji0JjG2fgpONQlALdx/AgGtiKdraWK
	 2BxvmnJV9G1fspbCuaCP6WKywoamhYMlAuUgQjg4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Date: Fri,  4 Dec 2026 18:52:11 +0900
Message-ID: <20261204100643.980430235@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.1.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.1.194-rc1
X-KernelTest-Deadline: 2026-12-06T10:07+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.1.194 release.
There are 1059 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.1.194-rc1

Jakub Kicinski <kuba@kernel.org>
    net: phylink: fix sphinx complaint about invalid literal

Jakub Kicinski <kuba@kernel.org>
    eth: ixgbe: fix the wake condition

Jakub Kicinski <kuba@kernel.org>
    eth: bnxt: fix the wake condition

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Ruben Wauters <ruben.wauters@linux.dev>
    drm/gud: fix potential divide error due to optimisation

Yaohan Li <shunsheng1218@gmail.com>
    nvme: stop asynchronous event work before ANA teardown

Cooper Morgan <ext-github@cwooper.dev>
    drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Christoph Hellwig <hch@lst.de>
    direct-io: remove IOCB_NOWAIT support

Nathan Chancellor <nathan@kernel.org>
    rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

Nathan Chancellor <nathan@kernel.org>
    mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()

Chris J Arges <carges@cloudflare.com>
    net: prevent receive header offset overflow during decapsulation

Carlos Bilbao <carlos.bilbao@kernel.org>
    scsi: target: iscsi: reject invalid size Extended CDB AHS

Eric Biggers <ebiggers@kernel.org>
    fscrypt: Initialize ->ci_master_key before publication

Shuai Liu <847807867@qq.com>
    xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Zhao Gongyi <zhaogongyi@bytedance.com>
    ext4: fix OOB memmove in ext4_xattr_set_entry

Guicai Ma <maguicai@kylinos.cn>
    KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: Update static calls before init

Sinan Turunc <enscrpt@pm.me>
    KEYS: serialise key instantiation against keyctl_chown_key()

Guicai Ma <maguicai@kylinos.cn>
    KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()

Henry Martin <bsdhenrymartin@gmail.com>
    KEYS: Fix crash on big_key read

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Fix asym key overflow in keyctl_pkey_verify()

Takashi Iwai <tiwai@suse.de>
    ALSA: oss: Fix deadlock at unregistering (again)

Suyuan Wang <stevewong@hust.edu.cn>
    ALSA: fireworks: Abort the transaction on a bus reset

Suyuan Wang <stevewong@hust.edu.cn>
    ALSA: firewire-lib: Abort the FCP transaction on a bus reset

Vasileios Almpanis <vasilisalmpanis@gmail.com>
    usb: gadget: f_uac1_legacy: fix double close of the ALSA devices

Dave Airlie <airlied@redhat.com>
    i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period

Xu Rao <raoxu@uniontech.com>
    vhost/net: Fix receive queue test in busy poll

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Flush exception route while replacing nexthop.

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Prevent rt6_insert_exception() for dying fib6_info.

Lance Yang <lance.yang@linux.dev>
    khugepaged: fix readahead lock inversion in collapse_file()

Lingbo Kong <quic_lingbok@quicinc.com>
    wifi: ath11k: modify the calculation of the average signal strength in station mode

Lingbo Kong <quic_lingbok@quicinc.com>
    wifi: ath11k: fix ack signal strength calculation

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: codel: bound the dropping loop per dequeue call

Christoph Hellwig <hch@lst.de>
    zram: return errors from read_from_bdev_sync

Christoph Hellwig <hch@lst.de>
    zram: fix synchronous reads

Hyunwoo Kim <imv4bel@gmail.com>
    rxrpc: Also unshare DATA/RESPONSE packets when paged frags are present

Hannes Reinecke <hare@kernel.org>
    nvme-tcp: sanitize request list handling

NeilBrown <neilb@suse.de>
    llist: add interface to check if a node is on a list.

Jaewon Jung <jaewon8868@gmail.com>
    tracing: Avoid undefined shifts for zero histogram map size

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Check for missing operand after operator in parse_pred()

koraynilay <koray.fra@gmail.com>
    smb: client: fix times assignments in cifs_posix_to_fattr()

koraynilay <koray.fra@gmail.com>
    smb: client: fix negative timestamps being read from smb

Praneeth Balasubramanian <praneeth@ucsb.edu>
    scsi: target: iscsi: Check for existing sessions only after authentication

Shao Mingyin <shao.mingyin@zte.com.cn>
    scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()

Shao Mingyin <shao.mingyin@zte.com.cn>
    scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()

Ciro Iriarte <ciro.iriarte+software@gmail.com>
    scsi: target: core: Parse APTPL res_type and res_scope as hex

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: zns: return the namespace lookup error for Identify

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: use overflow-safe range checks in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: handle short reads and writes in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-tcp: only wait for in-capsule data for inline SGLs

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-fc: reject duplicate queue IDs on Create Connection

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-tcp: require the R2T offset to match the data sent

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-loop: release the target request when SG setup fails

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-auth: use the parsed offset for the DH-CHAP key

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: don't discard frames with only a checksum error

Nathan Chancellor <nathan@kernel.org>
    net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()

Anthony Pighin <anthony.pighin@nokia.com>
    net: gianfar: clear the pending Rx skb when freeing the Rx ring

Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
    net: e1000: fix warning in iounmap on probe failure

Daniel Wade <danjwade95@gmail.com>
    net: bridge: fix skb leak of reinjected link-local frames

Daejun Park <daejun7.park@samsung.com>
    xfs: wait for direct I/O before swapping extents

Daejun Park <daejun7.park@samsung.com>
    xfs: break layouts before swapping extents

Ding Feng <dingf3ng@gmail.com>
    zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    xarray: fix index jumping backwards in xas_find()

Adrian Schlegel <me@adrianschlegel.com>
    x86/mce: Do not treat cache hierarchy errors as memory errors

WeitaoWang-oc <WeitaoWang-oc@zhaoxin.com>
    x86/apic/msi: Fix MSI interrupt affinity configuration

Zhao Feng <zhaofeng2@cmss.chinamobile.com>
    watchdog: npcm: fix sleeping clock call in restart handler

Matt Turner <mattst88@gmail.com>
    vgacon: Fall back to the dummy console if mapping VGA memory fails

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket

Sebastian Reichel <sebastian.reichel@collabora.com>
    spi: Fix runtime PM imbalance on pump transfer message error

Yves Bieri <yves.bieri@theori.io>
    sctp: do not free a new asoc peeled off while sendmsg slept

Cen Zhang <zzzccc427@gmail.com>
    ocfs2: serialize inode journal access with shutdown

Cen Zhang <zzzccc427@gmail.com>
    ocfs2: advance locking_state through the live cursor

Cen Zhang <zzzccc427@gmail.com>
    ocfs2/dlmfs: keep the superblock alive during lock work

Karl Mehltretter <kmehltretter@gmail.com>
    parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Karl Mehltretter <kmehltretter@gmail.com>
    parisc: Fix register corruption in 32-bit dynamic ftrace

Boyan Liu <yymhvert@gmail.com>
    scsi: sd_zbc: Cap zone report count by buffer size

Shao Mingyin <shao.mingyin@zte.com.cn>
    scsi: rdac: Keep the error status when controller lookup fails

Milan P. Gandhi <mgandhi@redhat.com>
    scsi: mpi3mr: Validate reply frame size bounds

Jiale Yao <yaojiale02@163.com>
    s390/dcssblk: Initialize device semaphore before sysfs registration

Gerald Schaefer <gerald.schaefer@linux.ibm.com>
    s390/appldata: Fix error handling in appldata_generic_handler()

Bradley Morgan <brads@mainlining.org>
    powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Nathan Chancellor <nathan@kernel.org>
    powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()

Jiale Yao <yaojiale02@163.com>
    powerpc/eeh: NUL-terminate force recovery input

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: widen the indirect RDMA context counters

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: reject zero-length buffer descriptors

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: bound the indirect descriptor table to the IU

Deep Shah <deepshah146@gmail.com>
    RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
    RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Nathan Chancellor <nathan@kernel.org>
    qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()

Shrikanth Hegde <sshegde@linux.ibm.com>
    PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
    mm/filemap: stop fault-around when the walk steps back

Aveline Noir <jm5905938@gmail.com>
    mm/damon/core: reset watermark wait state on each iteration

Gautam Menghani <gautam@linux.ibm.com>
    KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work

Gautam Menghani <gautam@linux.ibm.com>
    KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()

Gautam Menghani <gautam@linux.ibm.com>
    KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call

Gautam Menghani <gautam@linux.ibm.com>
    KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized

Amit Machhiwal <amachhiw@linux.ibm.com>
    KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: validate cport in received sync records

Zihan Xi <zihanx@nebusec.ai>
    ipvs: reject FTP control ports as data ports

Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
    ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Jaeyeong Lee <lee@jaeyeong.cc>
    net/tls: serialize context removal in tls_device_down()

Joas Antonio dos Santos <joasantonio108@gmail.com>
    mac802154: llsec: reject secured frames with security level 0

Henry Martin <bsdhenrymartin@gmail.com>
    ip6mr: prevent info-leak in ip6mr_cache_report()

Juan Parrado <jparrado.1817@gmail.com>
    Input: xpad - add support to Hori Real Arcade Pro 4

Yuan Yao <yaoyuan0329os@gmail.com>
    Input: trackpoint - add new TP JYT_NDT device variant id 7

Liu Chao <liuc63@xiaopeng.com>
    Input: goodix - reject a bak_ref length that cannot hold the checksum

Ivan Verbovoy <ivanverbovoy@gmail.com>
    Input: da7280 - do not advertise FF_GAIN

Wentao Liang <vulab@iscas.ac.cn>
    Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()

Ziheng Wei <zihengw03@163.com>
    hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()

Ziheng Wei <zihengw03@163.com>
    hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()

Wayne Ho <wayneho219@gmail.com>
    hwmon: (sht3x) Fix overflow when writing alert limits

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix swapped temperature tolerance register writes

Ziheng Wei <zihengw03@163.com>
    hwmon: (nct6775) Fix incorrect struct cast in beep callbacks

Rosen Penev <rosenp@gmail.com>
    hwmon: (dell-smm) Reject out-of-range pwm values

Vítor Hugo Silva <vitorhg20080@gmail.com>
    hwmon: (ads7871) Add error handle from spi_setup()

Xuanqiang Luo <luoxuanqiang@kylinos.cn>
    iavf: fix ASQ command buffer leak on init failure

Sung Byeongchan <tjdqudcks0424@naver.com>
    ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
    gpio: virtio: compute the line names size in a size_t

Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
    gpio: virtio: bound the line names block by its configured size

Junyoung Jang <graypanda.inzag@gmail.com>
    fuse: skip dcache instantiation for readdirplus names with embedded NUL

Miklos Szeredi <mszeredi@redhat.com>
    fuse: limit name size in listxattr

Weiming Shi <bestswngs@gmail.com>
    fbdev: vfb: Validate framebuffer geometry and memory size

Tim Douglas <me@timdoug.com>
    fbdev: valkyriefb: keep the framebuffer mapping size fixed

Xue Haolin <xuehaolin@uniontech.com>
    fbdev: sstfb: Error out if pixclock equals zero

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    fbdev: smscufx: keep the usb_device alive while ufx_data is in use

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    fbdev: smscufx: don't free registered framebuffer on probe error

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    fbdev: smscufx: allocate the size advertised in smem_len

Jianqiang Zou <jq.zou@outlook.com>
    fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()

Tim Douglas <me@timdoug.com>
    fbdev: macmodes: compare the pixel clock of each candidate mode

Steffen A. Mork <linux-dev@morknet.de>
    fbdev: fm2fb: Fix iomem access

Aristeu Rozanski <aris@redhat.com>
    EDAC/i5000: Fix slot number passed to determine_mtr()

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Serialize restricted DMA pool initialization

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-coherent: serialize reserved memory pool initialization

Sumit Gupta <sumitg@nvidia.com>
    cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Xu Rao <raoxu@uniontech.com>
    Bluetooth: MGMT: Fix runtime config status opcode

Joas Antonio dos Santos <joasantonio108@gmail.com>
    Bluetooth: hci_qca: clear qca_memdump when discarding dump packets

Alex Kazinsky <a.kazinsky@ideco.ru>
    blk-iocost: Fix overflow in donation weight calculation

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT

Chen Yuxi <chenyuxi19@huawei.com>
    ASoC: wm8962: Fix broken headset button caused by wrong guard constant

yzddMr6 <yzddmr6@gmail.com>
    ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

Julius Bairaktaris <julius@bairaktaris.de>
    ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Vineet Gupta <vgupta@kernel.org>
    ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Ye Weihua <yeweihua4@huawei.com>
    ALSA: pcm: oss: Restore params flag after failed reconfiguration

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate command body sizes before parsing

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: return an error when a shared GB surface has no backup buffer

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log missing primary planes only once

Vladimir Popov <popov.nkv@gmail.com>
    drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: do not hand the embedded sg_table to the PRIME core

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: avoid underflow when stripping short GuestInfo replies

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Start shader code at varying offsets in its BO

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Fix off-by-one in the shader record BO handle check

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Clear the slice caches before resetting a stalled GPU

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Check for a validated shader before reading its thread mode

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: check CRIU SVM priv data bounds before allocating

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: only unregister the ATPX handler if we registered it

David Rosca <david.rosca@amd.com>
    drm/amdgpu: Fix VCE buffer size check for DPB and input surface

Andrei Krautsou <an9949an@gmail.com>
    drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Wang Jiang <jiangwang@kylinos.cn>
    drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Joshua Horne <hornejd@etsu.edu>
    drm/amd/pm: send smu8 sclk level indices, not the level mask

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/radeon: only unregister the ATPX handler if we registered it

Andrey Misiurov <amisiurov@cloudlinux.com>
    drm/radeon: Bound GPIO I2C table entry count from VBIOS

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    drm/gud: avoid divide error in gud_stats_debugfs

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf, sockmap: Clear the redirect target after the stream parser runs

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: validate ngpios before use

Sahaj Chaudhari <sahaj123.sc@gmail.com>
    gpio: davinci: use controller-specific MMIO for BINTEN

Shravya KN <shravya.k-n@broadcom.com>
    tg3: Fix heap overflow in unbuffered NVRAM write path

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Skip management FW version when APE firmware is not ready

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Alexei Starovoitov <ast@kernel.org>
    bpf: Keep the MAC header in bpf_skb_change_tail()

Alexei Starovoitov <ast@kernel.org>
    bpf: Fail loads from a network header that was not set

Alexei Starovoitov <ast@kernel.org>
    bpf: Clear the data that bpf_msg_push_data() adds

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for dumps of xlated insns

Altgelt, Max (Nextron) <max.altgelt@nextron-systems.com>
    bpf: don't skip other information if xlated_prog_insns is skipped

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix reads past an enum in prints of BTF data

Alexei Starovoitov <ast@kernel.org>
    bpf: Add the symbol of a prog before its id

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not allow bpf_d_path() by an id of another BTF

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't clear saddr before ->put_port().

Nicolai Buchwitz <nb@tipi-net.de>
    net: systemport: accumulate the DIM packet and byte counters

Nicolai Buchwitz <nb@tipi-net.de>
    net: systemport: restart DIM from the default profile on start

Nicolai Buchwitz <nb@tipi-net.de>
    net: bcmgenet: reset the Rx discard count with the ring

Nicolai Buchwitz <nb@tipi-net.de>
    net: bcmgenet: accumulate the DIM packet and byte counters

Nicolai Buchwitz <nb@tipi-net.de>
    net: bcmgenet: keep DIM from getting stuck after close or suspend

Zak Kemble <zakkemble@gmail.com>
    net: bcmgenet: use napi_complete_done return value

Heng Qi <hengqi@linux.alibaba.com>
    linux/dim: move useful macros to .h file

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: use the correct override register 2 Gbps bit

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix the SRAB grant timeout check

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: initialize the jumbo frame size register offset

Andrea Parri <parri.andrea@gmail.com>
    ftrace: Fix lost recursion records in ftrace_record_recursion()

Shihuang Liu <shlomojune6@gmail.com>
    net: sock_reuseport: Check program type on the migration path

Christian Göttsche <cgzones@googlemail.com>
    jbd2: set JBD2_LOADED under j_state_lock

Filipe Manana <fdmanana@suse.com>
    btrfs: fix delayed inode count leak after failure to delete inode ref

Filipe Manana <fdmanana@suse.com>
    btrfs: unfold transaction abort at __btrfs_update_delayed_inode()

Qu Wenruo <wqu@suse.com>
    btrfs: do not utilize goto to implement delayed inode ref deletion

void0red <void0red@gmail.com>
    btrfs: handle btrfs_del_item errors in __btrfs_update_delayed_inode

Arnav Kapoor <kapoorarnav43@gmail.com>
    ASoC: SOF: control: reject out-of-range enum values

Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
    ASoC: SOF: control: Extend the optionality of IPC ops to IPC as well

Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
    ASoC: SOF: Add helper macro to be used to get an IPC ops

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params

Binbin Deng <18983559317@163.com>
    btrfs: wait for a grace period before freeing a new device

Filipe Manana <fdmanana@suse.com>
    btrfs: send: fix invalid access to inline extents in clone_range()

Eric Dumazet <edumazet@kernel.org>
    tun: flush uc and mc addresses in TUNSETLINK

Randy Dunlap <rdunlap@infradead.org>
    chardev: GPIO common access methods: repair non-kernel-doc comment

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio: Return success after monitoring requested events

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio: Preserve device listing errors in lsgpio

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio-hammer: Accept the maximum number of line offsets

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Use the registered global tracing parameter names

Kai Vehmanen <kai.vehmanen@linux.intel.com>
    ALSA: hda: intel: Release i915 power also when delayed probe fails

Uri Dar <udar@nvidia.com>
    net/mlx5: E-Switch, skip vport change work for disabled vports

Han Gao <gaohan@iscas.ac.cn>
    riscv: efi: Map runtime MMIO with device attributes

Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
    net: qrtr: ns: keep notifying local servers after a failed send

Chris Lew <quic_clew@quicinc.com>
    net: qrtr: ns: Ignore ENODEV failures in ns

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

ChanWoo Lee <cw9316.lee@samsung.com>
    scsi: ufs: ufs-mediatek: Remove unneeded code

Gal Pressman <gal@nvidia.com>
    net/mlx5e: Release FIB event work flows before dropping RTNL

Imre Kaloz <kaloz@kernel.org>
    net: marvell: prestera: disable port before changing its MAC mode

Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
    net: prestera: update PCS driver to use neg_mode

Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
    net: phylink: add PCS negotiation mode

Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
    net: phylink: provide phylink_pcs_config() and phylink_pcs_link_up()

Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
    net: sfp: add support for setting signalling rate

Jiayuan Chen <jiayuan.chen@linux.dev>
    ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Use guard() for locking

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Use CLASS() for fdget()/fdput()

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Use automatic cleanup of kfree()

Thomas de Gruijter <thomasdegruijter@pm.me>
    Bluetooth: MSFT: Only enable the advertisement filter with monitors

Jiale Yao <yaojiale02@163.com>
    usb: cdns3: report endpoint reset timeout

Eren Çakar <hey@erencakar.com>
    HID: letsketch: skip string descriptors the firmware does not implement

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor-hub: Remove clients before stopping hardware

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Register enable attribute after misc device

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Serialize misc device reads

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Fix state lifetime during removal

Chen Ni <nichen@iscas.ac.cn>
    HID: hid-sensor-custom: Convert comma to semicolon

Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
    HID: hid-sensor-custom: Convert to platform remove callback returning void

Koichiro Den <den@valinux.co.jp>
    dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Zhang Shurong <zhang_shurong@foxmail.com>
    dmaengine: rcar-dmac: Fix PM usage counter imbalance

SeungUk Nam <tmddnr49449@gmail.com>
    dmaengine: idxd: Free the minor number when cdev setup fails

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: order the TX ring index accesses

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: publish the buffer address before OWN

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: unmap RX buffers on stop with their mapped size

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: unmap the buffer of a dropped RX frame

Rafał Miłecki <rafal@milecki.pl>
    net: broadcom: bcm4908_enet: use build_skb()

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: release the TX ring on stop

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: drop a TX frame whose DMA mapping failed

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: fix the TX ring wrap

Jakub Kicinski <kuba@kernel.org>
    net: piggy back on the memory barrier in bql when waking queues

Jakub Kicinski <kuba@kernel.org>
    bnxt: use new queue try_stop/try_wake macros

Jakub Kicinski <kuba@kernel.org>
    ixgbe: use new queue try_stop/try_wake macros

Artemii Mashanov <ralerrdirsardx@gmail.com>
    cxgb4: allocate the full ethtool filter location array

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Disable sensor before hub close on removal

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Set owner for misc device

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor-hub: Synchronize callback removal with raw events

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MSFT: Free the response of the monitor commands

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MSFT: Protect the event prefix with hdev->lock

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: mgmt: Fix mesh transmission locking and lifetime

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: mgmt: Reject zero multi advertising rotation duration

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Don't create the BR/EDR channel while unregistered

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Check smp_data before using SMP_DEV()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Take req_sync lock in hci_power_on()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: mgmt: Fix read_index_list() buffer overflow

Shawn Lin <shawn.lin@rock-chips.com>
    phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Michail Andreas Michalopoulos <mike.michalo@gmail.com>
    ksmbd: sign the last response of a compound that ends early

Hongling Zeng <zenghongling@kylinos.cn>
    phy: ti-pipe3: Fix clock leaks in init/exit error paths

Hongling Zeng <zenghongling@kylinos.cn>
    phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources

Hongling Zeng <zenghongling@kylinos.cn>
    phy: ti: pipe3: Fix clock resource leak on probe errors

Hongling Zeng <zenghongling@kylinos.cn>
    phy: ti-pipe3: Fix ignored clock enable return value in init

Felix Gu <ustc.gu@gmail.com>
    phy: ingenic: fix unbalanced regulator disable in exit

Sasha Levin <sashal@kernel.org>
    selftests: drivers/s390x: Select uvdevice tests using the target architecture

Colton Lewis <coltonlewis@google.com>
    irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs

Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
    reset: scmi: Set the device for the reset controller

Fuad Tabba <fuad.tabba@linux.dev>
    irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Fuad Tabba <fuad.tabba@linux.dev>
    irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them

Myeonghun Pak <mhun512@gmail.com>
    memory: tegra: Shut down Tegra210 EMC timers before teardown

Oleg Keri <okerixx@gmail.com>
    soundwire: qcom: disable the interrupt before gating the clock

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Unregister notifier on enable failure

Zhengping Jiang <jiangzp@google.com>
    HID: vivaldi: avoid redundant feature report reads per usage

Shashikirana H K <shashikiranah@chromium.org>
    HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Julian Braha <julianbraha@gmail.com>
    firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n

Jeff Johnson <jeff.johnson@oss.qualcomm.com>
    Revert "wifi: ath10k: Stop unanswered temperature reads"

Julian Anastasov <ja@ssi.bg>
    ipvs: honor the overload state and do not enter it forever

Julian Anastasov <ja@ssi.bg>
    ipvs: read flags and seqs in master atomically

Boyuan Zhang <boyuan.zhang@amd.com>
    drm/amdgpu/vcn4: avoid rereading IB param length

Antoniu Miclaus <antoniu.miclaus@analog.com>
    iio: frequency: admv1013: fix NULL pointer dereference on str

Christopher Hoover <ch@murgatroid.com>
    iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change

Josef Bacik <josef@toxicpanda.com>
    w1: w1_therm: lock the list of slaves for the bulk read

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths

Sean Anderson <sean.anderson@linux.dev>
    usb: dwc3: Always deassert xilinx resets

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Wait for End Transfer completion on ep disable

Ihor Urazov <z0rc3r@gmail.com>
    usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Josef Bacik <josef@toxicpanda.com>
    serial: rda: free the interrupt on shutdown

Thomas Gleixner <tglx@linutronix.de>
    serial: rda: Use port lock wrappers

Pei Xiao <xiaopei01@kylinos.cn>
    usb: dwc3: gadget: Fix use-after-free in dwc3_gadget_free_endpoints due to race condition

wuyuehong <wuyuehong@cmss.chinamobile.com>
    dm snapshot: fix discard_granularity unit in snapshot_io_hints

Weijiang Zhou <weijiang.zhou@unisoc.com>
    dm-verity: don't restart or panic on errors during system shutdown

Daejun Park <daejun7.park@samsung.com>
    ovl: bump the impure dir version when linking a file with origin

Amir Goldstein <amir73il@gmail.com>
    ovl: do not read the flags of a put upper dentry in lookup

Takashi Iwai <tiwai@suse.de>
    Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: PM: Avoid initializing power management for absent devices

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints

Elson Serrao <elson.serrao@oss.qualcomm.com>
    usb: dwc3: clear forceRM when issuing EndTransfer

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Reinitiate stream for all host NoStream behavior

Christopher Hoover <ch@murgatroid.com>
    iio: temperature: hid-sensor-temperature: Use per-instance callbacks

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    ovl: reject different lower idmaps on the same fs

Daejun Park <daejun7.park@samsung.com>
    dm: fail a REQ_PREFLUSH bio with data when its preflush fails

Ming-Hung Tsai <mtsai@redhat.com>
    dm: fix use-after-free when dm_get_device() widens the open mode

Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
    dm cache: validate the discard block size before narrowing

liuyong <pkfxxxing@gmail.com>
    smb: client: validate descriptor headers before query result allocation

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    usb: gadget: u_serial: pin ports while TTYs are installed

Josef Bacik <josef@toxicpanda.com>
    misc: vmw_vmci: wait for callbacks in event unsubscribe

Uladzislau Rezki (Sony) <urezki@gmail.com>
    misc: vmw_vmci: Rename kvfree_rcu() to kvfree_rcu_mightsleep()

Joseph Qi <joseph.qi@linux.alibaba.com>
    smb: client: skip NULL channel in __cifs_put_smb_ses()

Sasha Levin <sashal@kernel.org>
    selftests: net: reuseport_bpf_numa: include stdbool.h

Andrey Skvortsov <andrej.skvortzov@gmail.com>
    Bluetooth: btrtl: fix out of bounds memory access

Andrey Skvortsov <andrej.skvortzov@gmail.com>
    Bluetooth: hci_h5: Add ability to allocate memory for private data

Karl Mehltretter <kmehltretter@gmail.com>
    mtd: core: avoid double-free of OTP NVMEM device

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: name regmaps to fix debugfs collisions

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Reject array count on non-dereference string sources

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: drain link readers before stopping removed links

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Fix user-space dereference string array store type

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211_hwsim: ignore non-generic netlink releases

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Enable newly appended probe when target event is enabled

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Check enabled and busy state before unlinking sibling probes

Ian Bridges <icb@fastmail.org>
    ksmbd: skip metadata-only opens in sharing checks

Seiji Nishikawa <snishika@redhat.com>
    sched/core: Do not touch SMT siblings that have not joined the core yet

Andrea Parri <parri.andrea@gmail.com>
    sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Andrea Parri <parri.andrea@gmail.com>
    sched/deadline: Fix spurious -EPERM for migration-disabled tasks

Anton Lundin <glance@ac2.se>
    hwmon: (nct6775) Handle dual use registers

Zhao Feng <zhaofeng2@cmss.chinamobile.com>
    watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog

Chen Ni <nichen@iscas.ac.cn>
    watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Fix updates of cached resolved frequency and index

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Track DMA mapping state

Tim Menninger <tmenninger@everpuredata.com>
    pNFS: avoid repeatedly cancelling I/O for the same lseg

Hyunjung Ko <hj351016@gmail.com>
    tpm: flush timeout work outside buffer_mutex to avoid deadlock

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Improve suspend-resume synchronization

Cheng Yongkang <teel4res@gmail.com>
    fs/splice: clamp an over-reported write_iter result

Zihan Xi <zihanx@nebusec.ai>
    netfilter: nf_dup: preserve guard across NFQUEUE reinjection

Joas Antonio dos Santos <joasantonio108@gmail.com>
    gtp: free the skb after handling an echo response

Yingjie Wang <x-professor@outlook.com>
    tcp: free saved_syn after an RCU grace period

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Shashank Mohan Jain <jain.sm@gmail.com>
    errseq: don't let errseq_check_and_advance() hide later errors

Zijun Hu <quic_zijuhu@quicinc.com>
    errseq: eliminate special limitation for macro MAX_ERRNO

Ian Ray <ian.ray@gehealthcare.com>
    mmc: sdhci-esdhc-imx: map unsupported driver type to Type B

Anfernee Cao <anferneemelokc5@gmail.com>
    mmc: sunxi: fix clock and runtime PM leaks on probe failure

Runyu Xiao <runyu.xiao@seu.edu.cn>
    mmc: omap: synchronize clock timer before disabling fclk

Yuansheng Yang <0xbeac@gmail.com>
    KEYS: Protect pkey method checks against type removal

Mohammed EL Kadiri <med08elkadiri@gmail.com>
    keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Switch ftrace ops when adding probe with post_handler

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Validate re-registration earlier in register_kretprobe()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix error return and slot leak in __register_kprobe()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Adopt guard() and scoped_guard()

David Carlier <devnexen@gmail.com>
    tracing/eprobe: Install the trigger for every instance that enables the eprobe

Chuang Wang <nashuiliang@gmail.com>
    tracing/eprobe: Iterate trace_eprobe directly

Andrew Davison <andy@dvsn.net>
    ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set

Olivier Louvignes <olivier@mgcrea.io>
    mmc: jz4740: Remove the host before resetting the controller

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: imu: inv_mpu6050: fix swapped accel and gyro startup times

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: proximity: sx9500: ignore event config writes that don't change state

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: common: scmi_sensors: fix truncating 64-bit divisions

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: proximity: sx9360: fix sampling frequency write and available range

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove IPV6_ADDRFORM.

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Set unhashed_state in inet_twsk_hashdance_schedule().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Do not allow buggy transitions between ehash and lhash2.

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Close only opened braces in compact output

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    Bluetooth: btusb: fix use-after-free in force_poll_sync

Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
    serial: sh-sci: Check that the DMA cookie is valid

Salman Alghamdi <me@cipherat.com>
    staging: rtl8723bs: rtw_mlme: add bounds checks before ie_length subtraction

Felix Fietkau <nbd@nbd.name>
    wifi: mt76: mt7915: clear wcid mask under mutex after RCU pointer clear

Mark Bundschuh <mkbund@amazon.com>
    dm: fix infinite loop in dm_blk_do_report_zones()

Ian Abbott <abbotti@mev.co.uk>
    comedi: comedi_bond: Fix leak of opened device references

Wahid Khan <wahidzk0091@gmail.com>
    ksmbd: refuse to read a handle that is not open for reading

Jiwoo Kim <arpe1618@gmail.com>
    ksmbd: pin parent dentries in SMB2 CREATE ACL path

Andrea Parri <parri.andrea@gmail.com>
    sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    crypto: caam - reject overlong RSA CRT parameters

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Phat Dinh <phatdt1116@gmail.com>
    perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit

Eric Dumazet <edumazet@kernel.org>
    net: wait for in-flight device unregistrations before netns dismantle

Eric Dumazet <edumazet@kernel.org>
    net: gro: do not undo remote checksum offload on merged packets

Hyunwoo Kim <imv4bel@gmail.com>
    tcp: do not coalesce segments after FIN

Tim Menninger <tmenninger@everpuredata.com>
    xprtrdma: serialize unmap_sync with xprt_disconnect

Jiabin Deng <dengjiabin2023@gmail.com>
    net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported

Avihai Horon <avihaih@nvidia.com>
    RDMA/mlx5: Remove pcie_relaxed_ordering_enabled() check for RO write

Vlastimil Babka (SUSE) <vbabka@kernel.org>
    mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: don't undo another isolation in alloc_contig_range

Gregory Price (Meta) <gourry@gourry.net>
    mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt

Gregory Price (Meta) <gourry@gourry.net>
    mm/hugetlb: retry the pool walk when the zonelist is rebuilt

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry allocations that raced with a zonelist rebuild

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: snapshot the preferred zone against shrink rebuilds

Josef Bacik <josef@toxicpanda.com>
    mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone

Wei Yang <richard.weiyang@gmail.com>
    mm: improve code consistency with zonelist_* helper functions

Filipe Manana <fdmanana@suse.com>
    btrfs: fix xattr replace when multiple xattrs are packed in the same item

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    Bluetooth: hci_sysfs: Fix NULL pointer dereference in device_del()

Yuya Kusakabe <yuya.kusakabe@gmail.com>
    net: ipv6: keep room for the mac header in dst_dev_overhead()

Pauli Virtanen <pav@iki.fi>
    Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()

Shaurya Rane <ssrane_b23@ee.vjti.ac.in>
    Bluetooth: L2CAP: Fix use-after-free in l2cap_unregister_user

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Fix corrupted list in hci_chan_del

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    bootconfig: Trim unquoted values at end of file

Su Hui <suhui@nfschina.com>
    fs/stat.c: avoid harmless garbage value problem in vfs_statx_path()

Sandipan Das <sandipan.das@amd.com>
    perf/x86/amd/uncore: Avoid PMU registration if counters are unavailable

Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
    powerpc/watchdog: disable watchdog when watchdog_thresh=0

Hyunwoo Kim <imv4bel@gmail.com>
    tcp: fix NULL pointer dereference when restarting a Fast Open listener

Mani Tofigh <mt4022@columbia.edu>
    nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()

Henry Martin <bsdhenrymartin@gmail.com>
    sctp: fix skb_over_panic when adding addresses with a pending delete of another family

Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
    fou: reserve headroom before pushing the encap header

Karl Mehltretter <kmehltretter@gmail.com>
    iio: trigger: Return an error when the trigger has no free irq

Changyul Lee <lcy8047@gmail.com>
    iio: trigger: free the trigger ID after device_del()

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: proximity: sx9324: fix out-of-bounds read of scan period table

Shashank Mohan Jain <jain.sm@gmail.com>
    iio: magnetometer: mmc35240: leave cache-only mode before the cache sync

Alexander Sarmanow <as@discnull.de>
    iio: light: vcnl4035: Fix reversed ALS mode bit

Jan Remes <jan.remes@mycroftmind.com>
    iio: light: tsl2591: don't divide by zero

Jiale Yao <yaojiale02@163.com>
    iio: imu: kmx61: reject duplicate event disable

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes

Vidhu Sarwal <vidhu.linux@gmail.com>
    iio: humidity: am2315: fix negative temperature decoding

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    iio: hid-sensors: fix fractional part for unit exponents -7 and -8

Maximilian Czirr <maxx-cz@web.de>
    iio: hid-sensor: Fix scale for magnetic north heading

Jiale Yao <yaojiale02@163.com>
    iio: gyro: bmg160: reject duplicate event disable

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    iio: dac: mcp4725: Update the cached DAC value only on success

Nikhil Gautam <nikhilgtr@gmail.com>
    iio: atlas-ezo: Fix humidity channel read support

Andrea Amer <and.amer@gmail.com>
    iio: afe: rescale: expose offset if rescaler or source has one

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    iio: accel: kxsd9: Fix potential use-after-free on removal

Billy Tsai <billy_tsai@aspeedtech.com>
    dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: serialise MCR accesses

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: fix potential use-after-free on disconnect

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: fix potential fifo corruption

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: move initial termios update to open()

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: fix potential NULL-deref at open

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: fix potential close() use-after-free

Johan Hovold <johan@kernel.org>
    USB: serial: io_edgeport: fix NULL-deref on early status

Johan Hovold <johan@kernel.org>
    USB: serial: upd78f0730: fix NULL-deref on hangup

Tristan Madani <tristan@talencesecurity.com>
    USB: serial: sierra: validate URB length in instat callback

Hui Peng <benquike@gmail.com>
    USB: serial: garmin_gps: validate packet data length in nat_receive()

Josef Bacik <josef@toxicpanda.com>
    w1: w1_therm: leave the slaves of other families alone

Josef Bacik <josef@toxicpanda.com>
    w1: use the bus mutex for the "rw" file

Josef Bacik <josef@toxicpanda.com>
    w1: remove the master's files before taking its locks

Josef Bacik <josef@toxicpanda.com>
    w1: netlink: drop the slave after the bus is unlocked

Josef Bacik <josef@toxicpanda.com>
    w1: ds28e04: use the bus mutex to talk on the bus

Josef Bacik <josef@toxicpanda.com>
    w1: ds2805: use the bus mutex to talk on the bus

Josef Bacik <josef@toxicpanda.com>
    w1: ds2482: set the strong pull-up with its byte

Josef Bacik <josef@toxicpanda.com>
    w1: don't hold list_mutex while a slave is torn down

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: fix system suspend and resume PHY handling

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Track a timed out End Transfer

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Reset endpoint flags on controller start

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Reject requests to a disabled endpoint

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Recover from End Transfer timeout

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: dwc3: gadget: Clear delayed stop on End Transfer completion

Brian Ellis <brianellis@gotenna.com>
    usb: gadget: u_serial: fix NULL deref in gs_close() after failed open

Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
    usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty

Sonali Pradhan <sonalipradhan@google.com>
    usb: gadget: f_midi: fix UAF race during IN request handling

Yu Zhang <yuz08559@gmail.com>
    usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF

Uttkarsh Aggarwal <uttkarsh.aggarwal@oss.qualcomm.com>
    usb: typec: ucsi: Set ucsi->connector before enabling notifications

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    usb: usbtest: prevent divide by zero in simple_io() with zero length

Olivier Kaloudoff <olivier.kaloudoff@gmail.com>
    usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)

Josef Bacik <josef@toxicpanda.com>
    USB: serial: oti6858: fix the teardown order in close

Johan Hovold <johan@kernel.org>
    USB: serial: garmin_gps: fix deadlock on reset request

Rishabh Jain <rishabh.jain1198@gmail.com>
    usb: pci-quirks: always assert xHCI OS ownership

Jiri Slaby (SUSE) <jirislaby@kernel.org>
    tty: fix misapplied compat_ptr() in tty_compat_ioctl()

Josef Bacik <josef@toxicpanda.com>
    serial: samsung: put the previous baud clock

Josef Bacik <josef@toxicpanda.com>
    serial: samsung: don't leak the tty on an RX IRQ

Josef Bacik <josef@toxicpanda.com>
    serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud

Jiale Yao <yaojiale02@163.com>
    misc: ibmvmc: initialize HMC state before device registration

Guangshuo Li <lgs201920130244@gmail.com>
    misc: bcm-vk: fix DMA allocation memory leak

Josef Bacik <josef@toxicpanda.com>
    iio: hid-sensors: fix a division by zero

Josef Bacik <josef@toxicpanda.com>
    iio: addac: ad74413r: fix the values of set_multiple

Josef Bacik <josef@toxicpanda.com>
    comedi: vmk80xx: report failed transfers of the K8061

Josef Bacik <josef@toxicpanda.com>
    comedi: ni_tio: Fix overflow of the clock period

Josef Bacik <josef@toxicpanda.com>
    comedi: ni_660x: don't poll without a DMA channel

Josef Bacik <josef@toxicpanda.com>
    comedi: addi_apci_1500: fix clearing of the gate enable

Chris Mason <mason@kernel.org>
    vt: serialise the producers of the flip buffer

Mikulas Patocka <mpatocka@redhat.com>
    dm-thin: fix parsing of feature arguments

Mikulas Patocka <mpatocka@redhat.com>
    dm-thin: fix leak if __set_snapshot_details fails

Jay Vadayath <jay@artiphishell.com>
    dm-raid: bound array_position before indexing failed_devices

Mikulas Patocka <mpatocka@redhat.com>
    dm-integrity: don't attempt to commit journal on disabled device

Sinan Polat <sinan86polat@gmail.com>
    dm-integrity: don't recalculate with HMAC because of a dirty bitmap

Josef Schlehofer <pepe.schlehofer@gmail.com>
    dm-crypt: defer async write submission to write thread

Mikulas Patocka <mpatocka@redhat.com>
    dm-cache: fix ending a cursor that never began

Mikulas Patocka <mpatocka@redhat.com>
    dm-cache: fix NULL pointer dereference on open failure

Kyrylo Biryuk <illofspeed@gmail.com>
    dm zoned: do not reclaim a random zone into another random zone

Kyrylo Biryuk <illofspeed@gmail.com>
    dm zoned: back off when reclaim cannot make progress

Chen Cheng <chencheng@fnnas.com>
    dm snapshot: fix discard writing into the next COW chunk

Mikulas Patocka <mpatocka@redhat.com>
    dm persistent data: don't leak bufio buffer if find_leaf fails

Mikulas Patocka <mpatocka@redhat.com>
    dm persistent data: don't ignore writeback errors

Mikulas Patocka <mpatocka@redhat.com>
    dm persistent data: test return value of node_copy

Mikulas Patocka <mpatocka@redhat.com>
    dm-sysfs: fix misbehavior if kobject_init_and_add fails

Yingjie Wang <1075151112@qq.com>
    dm thin: avoid wrapping no_space_timeout

Yingjie Wang <x-professor@outlook.com>
    dm mpath: cap queue_if_no_path_timeout_secs

shao.mingyin@zte.com.cn <shao.mingyin@zte.com.cn>
    dm mpath: fix buffer overflow in parse_hw_handler()

Zhao Feng <zhaofeng2@cmss.chinamobile.com>
    dm crypt: fix use of uninitialized percpu_counter in ctr error path

Edward Adam Davis <eadavis@sina.com>
    dm cache: reject kcopyd client destory if it setup failed

shao.mingyin@zte.com.cn <shao.mingyin@zte.com.cn>
    dm log userspace: drop the device reference on error

Joseph Qi <joseph.qi@linux.alibaba.com>
    smb: client: hold the inode across cifs_oplock_break()

Paulo Alcantara <pc@manguebit.org>
    smb: client: flush deferred handles of other names before a hard link open

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't block dying tasks waiting for writeback on close

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    smb: client: bound invalid NTLMSSP signature diagnostic

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: sodaville: fix use-after-free bug when registering the irqchip

Cunhao Lu <1579567540@qq.com>
    gpio: rockchip: Fix debounce arithmetic for GPIO v2

Guangshuo Li <lgs201920130244@gmail.com>
    gpio: brcmstb: fix UAF after IRQ domain setup failure

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: bound pending OCB station allocations

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: bound pending IBSS station allocations

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: recheck the OCB station limit before insertion

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: recheck the IBSS station limit before insertion

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: recheck injected headers after removing FCS

Wahid Khan <wahidzk0091@gmail.com>
    wifi: cfg80211: don't truncate the merged MBSSID profile length

Zhao Li <enderaoelyther@gmail.com>
    wifi: cfg80211: release rejected nontransmitted BSS reference

Mehmet Fide <mehmet.fide@screeningeagle.com>
    wifi: ath9k_htc: do not start ANI before the first channel is set

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()

Weiming Shi <bestswngs@gmail.com>
    sctp: reset stored flag for each association

Tim Budding <tim.budding@gmail.com>
    sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED

Tim Budding <tim.budding@gmail.com>
    sctp: fix I-FORWARD-TSN handling of fragments on other streams

Andrey Misiurov <andrey.misyrov@gmail.com>
    sctp: fix ASCONF address change on single-homed hosts

Kyle Zeng <kylebot@openai.com>
    sctp: avoid requeueing pending control chunks

Tim Budding <tim.budding@gmail.com>
    sctp: abort unordered partial delivery when its message is skipped

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Don't trust userspace-supplied result field in format check

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path

Stanislav Aleksandrov <lightofmysoul@gmail.com>
    hwmon: (max31760) Report 0 RPM before the first fan speed measurement

Stanislav Aleksandrov <lightofmysoul@gmail.com>
    hwmon: (max31760) Leave standby mode at probe

Stanislav Aleksandrov <lightofmysoul@gmail.com>
    hwmon: (max31760) Fix the local temperature limit registers

Sudeep Holla <sudeep.holla@kernel.org>
    hwmon: (scmi) Check channel config allocation

Pablo Mazzini <pmazzini@gmail.com>
    hwmon: (sy7636a) fix negative temperatures

Rupesh Majhi <zoone.rupert@gmail.com>
    hwmon: (aht10) Fix update_interval overflow on 64-bit

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    xen/pvcalls: destroy the per-socket workqueue on release

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    xen/pvcalls: unwind pvcalls_new_active_socket() step by step

Andrey Misiurov <andrey.misyrov@gmail.com>
    xen/gntdev: fix deadlock between map ioctl and mmap

Dave Hansen <dave.hansen@linux.intel.com>
    x86/mm: Ensure write visibility during LDT installation

Guanglei Zhu <zhugl3@xiaopeng.com>
    tpm: eventlog: check the payload size before reading tag events

Takashi Iwai <tiwai@suse.de>
    tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path

Hungyu Lin <dennylin0707@gmail.com>
    timekeeping: Read getboottime64() offsets under the sequence counter

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    software node: only let the owner release a managed node

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Cache post-resolution target frequency in __resolve_freq()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: intel_pstate: Clear last written P-state value on suspend

Li RongQing <lirongqing@baidu.com>
    cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()

Zhao Gongyi <zhaogongyi@bytedance.com>
    arm64: ptrace: don't warn on missing siginfo in a group-stop

Cheng Yongkang <teel4res@gmail.com>
    fs/proc: fix the write length returned by proc_sys_call_handler()

HyeongJun An <sammiee5311@gmail.com>
    fs/adfs: bound directory entry name length in adfs_fplus_getnext()

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    crypto: essiv - fix use-after-free in AEAD path

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    Bluetooth: hci_qca: fix use-after-free in ibs debugfs files

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    PM: runtime: Update last_busy in rpm_resume() for active devices

Joas Antonio dos Santos <joasantonio108@gmail.com>
    openvswitch: advance by the real header length in get_ipv6_ext_hdrs()

Tim Menninger <tmenninger@everpuredata.com>
    NFSv4: Prevent indefinite waits for out-of-order OPEN stateids

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: act_ife: require a full Ethernet header on egress

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: act_ife: encode configured zero metadata values

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: sch_teql: reject qdiscs from another network namespace

Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
    netfilter: xt_recent: do not call remove_proc_entry() under recent_lock

Erni Sri Satya Vennela <ernis@linux.microsoft.com>
    hv_netvsc: Stop PPI parsing on invalid metadata

Chengfeng Ye <nicoyip.dev@gmail.com>
    ipvs: fix protocol data lifetime during namespace teardown

Chengfeng Ye <nicoyip.dev@gmail.com>
    ipvs: Defer application parent freeing until after RCU readers

Yingjie Wang <1075151112@qq.com>
    ipv6: reject routes without an inet6_dev

Xia Yan <yanxia@cmss.chinamobile.com>
    ipv6: fix cached route reuse for control messages

Daniël Trujillo <datrujillo@nvidia.com>
    ipv4: fib_trie: prevent speculative out-of-bounds child access

Kyle Zeng <kylebot@openai.com>
    ipv4: keep XFRM headers out of corked skb lengths

Kyle Zeng <kylebot@openai.com>
    mptcp: reject DATA_ACKs against a reversed send interval

Zixuan Chai <petalzu987@gmail.com>
    seg6: validate state in netfilter continuations

Rishikesh Jethwani <rjethwani@purestorage.com>
    tls: only install push_pending_record for a TX context

Hungyu Lin <dennylin0707@gmail.com>
    tsacct: Keep task begin times stable across suspend

Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
    net: mana: report RX checksum offload for IPv6

Jens Axboe <axboe@kernel.dk>
    net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls

Tapio Reijonen <tapio.reijonen@vaisala.com>
    net: dsa: microchip: initialize the IRQ access mutex

Jun Yang <junvyyang@tencent.com>
    net: bridge: use one headroom snapshot for ND replies

Kyle Zeng <kylebot@openai.com>
    net/rds: Do not unpin a page after a failed atomic pin

Davidlohr Bueso <dave@stgolabs.net>
    mctp: accept MSG_CMSG_COMPAT in recvmsg

Kyle Zeng <kylebot@openai.com>
    macsec: reject frames that decapsulate into runt Ethernet frames

Edward Adam Davis <eadavis@qq.com>
    ext4: avoid infinite loops caused by residual data

Jean-Paul Sergent <jpsergent@gmail.com>
    net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: detect zonelist rebuilds from memory hot-add

Josef Bacik <josef@toxicpanda.com>
    mm/page_alloc: keep the pagesets of an empty zone

Josef Bacik <josef@toxicpanda.com>
    mm/memory_hotplug: resize zones under their seqlock

Gregory Price (Meta) <gourry@gourry.net>
    mm/mmzone: read the zoneref slot once in zonelist_zone()

Christian Brauner <brauner@kernel.org>
    aio: don't let exit_aio() return before complete() is done

Mani Tofigh <mt4022@columbia.edu>
    eventpoll: wake the next waiter when a woken waiter is killed

Igor Velkov <iav@iav.lv>
    mmc: meson-gx: name the limit of the CMD_CFG timeout field

Igor Velkov <iav@iav.lv>
    mmc: meson-gx: report the longest busy wait the controller can do

Igor Velkov <iav@iav.lv>
    mmc: meson-gx: honour the busy timeout for R1b commands

Igor Velkov <iav@iav.lv>
    mmc: meson-gx: report busy from DAT0 alone

Anfernee Cao <anferneemelokc5@gmail.com>
    mmc: mmci: fix DMA channel leak when mmc_add_host() fails

Steven Rostedt <rostedt@goodmis.org>
    tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc

Gichoon Han <gichoon.han@samsung.com>
    ALSA: usb-audio: Drop capture packets with bogus actual_length

Sergei Nizovtsev <snizovtsev@cloudlinux.com>
    ALSA: caiaq: Kill EP1 URB before unregistering the input device

Zhiqi Zhang <zhiqizhangg@gmail.com>
    bootconfig: Allow keys with the maximum supported depth

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Verify the key identity in __key_unlink_begin

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE

Yishai Hadas <yishaih@nvidia.com>
    RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access

Eric Dumazet <edumazet@kernel.org>
    tun: clear stale skb->protocol of NAPI frags skbs

Pauli Virtanen <pav@iki.fi>
    Bluetooth: L2CAP: take chan->lock for l2cap_chan_add/ready/del

Brian Norris <briannorris@chromium.org>
    PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)

Shakeel Butt <shakeel.butt@linux.dev>
    kernfs: avoid READ_ONCE() on a kgid_t in kernfs_new_node()

John Johansen <john.johansen@canonical.com>
    apparmor: advertise that sctp is being mediated

John Johansen <john.johansen@canonical.com>
    apparmor: fix check SCTP bind, and connect permission checks

Kyle Zeng <kylebot@openai.com>
    tcp: avoid double destroy in tcp_abort() of an unaccepted child

Jakub Kicinski <kuba@kernel.org>
    eth: bnxt: don't leak buffers when XDP agg buffer allocation fails

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    apparmor: check connect permission for SCTP

Maxime Bélair <maxime.belair@canonical.com>
    apparmor: convert duplicated dfa transitions to match_char()

Maxime Bélair <maxime.belair@canonical.com>
    apparmor: fix table_size() integer overflow on 32 bit

Kunhai Dai <daikunhai@didiglobal.com>
    blk-iocost: publish hweights as one atomic value

Josef Bacik <josef@toxicpanda.com>
    drbd: stop the start_resync timer of a dying device

Josef Bacik <josef@toxicpanda.com>
    blk-mq: exit the hctxs of a queue under tag_list_lock

Dominik Maier <dmnk@google.com>
    xattr: always invoke cap_convert_nscap() for security.capability writes

Linkui Xiao <xiaolinkui@kylinos.cn>
    net: bridge: netlink: do not clear the vlan info dump error

Chuck Lever <cel@kernel.org>
    tls: Honor O_NONBLOCK in tls_sw_splice_read()

Josef Bacik <josef@toxicpanda.com>
    blk-throttle: make blkio.reset_stats reset I/O counts

Josef Bacik <josef@toxicpanda.com>
    blk-throttle: pass the I/O counts of a dead group on

Josef Bacik <josef@toxicpanda.com>
    blk-iolatency: flush enable_work after going offline

Josef Bacik <josef@toxicpanda.com>
    blk-cgroup: don't free a blkg with its punt work queued

Namjae Jeon <linkinjeon@kernel.org>
    ksmbd: return complete and aligned stream information

Rishikesh Jethwani <rjethwani@purestorage.com>
    tls: keep TX and RX hardware offload on the same device

Fernando Fernandez Mancera <fmancera@suse.de>
    devlink: region: fix snapshot id leak on kernel-allocated ids

Allison Henderson <achender@kernel.org>
    net/rds: do not fail init when CONFIG_SYSCTL=n

Paolo Abeni <pabeni@redhat.com>
    gtp: hold RCU in gtp_genl_send_echo_req()

Tal Zussman <tz2294@columbia.edu>
    ceph: wait for pending fscache write in write_folio_nounlock()

Dimitris Charisis <dchar@cslab.ece.ntua.gr>
    maple_tree: fix maple_range_64 crashes in RCU mode

Pooyan Azad <pooyan.azadparvar@gmail.com>
    zram: fix short reads from block_state

Willem de Bruijn <willemb@google.com>
    virtio-net: fix frag overflow in big packets receive

Sasha Levin <sashal@kernel.org>
    selftests/proc: proc-pid-vm: fix unused variable warning on non-x86

Namjae Jeon <linkinjeon@kernel.org>
    ksmbd: disconnect on invalid encryption transform flags

Henry Hu <huhai@kylinos.cn>
    ksmbd: report IPv4 and IPv6 addresses independently in iface query

Henry Hu <huhai@kylinos.cn>
    ksmbd: fix iface_list use-after-free during server reset

Ovidiu Panait <ovidiu.panait.rb@renesas.com>
    net: stmmac: Track the TX DMA threshold per queue

Eric Dumazet <edumazet@kernel.org>
    ip6mr: clear skb->cb[] in reg_vif_xmit()

Rosen Penev <rosenp@gmail.com>
    net: phy: marvell: keep WOL_EIE across interrupt reconfiguration

James Hilliard <james.hilliard1@gmail.com>
    xsk: freeze deferred pool teardown without blocking unregister

Yongzhao Chen <yongzhao.derek@gmail.com>
    net: phy: qca83xx: read resolved QCA8337 link status

Serhat Kumral <serhatkumral1@gmail.com>
    RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

Cen Zhang <zzzccc427@gmail.com>
    ALSA: aloop: Keep shared timer callbacks alive through close

Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>
    pNFS/flexfiles: make pg_init retry loops killable

Tigran Mkrtchyan <tigran.mkrtchyan@desy.de>
    nfsv4/pnfs: use the MDS authflavor for data server connections

Cen Zhang <zzzccc427@gmail.com>
    ALSA: jack: Pin the module while debugfs files are open

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    netfilter: flowtable: reset transport header after nf_flow_encap_pop()

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: clear the event clock flags when a line is released

Woojin Ji <random6.xyz@gmail.com>
    bpf: Zero-extend the index in inlined bpf_get_func_arg()

Josef Bacik <josef@toxicpanda.com>
    bpf, cpumap: Hold the device of frames in the queue

Josef Bacik <josef@toxicpanda.com>
    bpf: Keep the symbols of a program until it has ended

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let an extension reach further into the context than its target

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't take an extension for a writable raw tracepoint program

Josef Bacik <josef@toxicpanda.com>
    bpf: Assume no bounds for a writable tp with tail calls

Josef Bacik <josef@toxicpanda.com>
    bpf: Assume no bounds for buffers behind a tail call

Josef Bacik <josef@toxicpanda.com>
    bpf: Read the probe of a perf event under event_mutex

Josef Bacik <josef@toxicpanda.com>
    bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit

Josef Bacik <josef@toxicpanda.com>
    bpf: Reject sleepable programs for task_vma iterator

Josef Bacik <josef@toxicpanda.com>
    bpf: Use the frame mem type in devmap egress XDP

Yuan Chen <chenyuan@kylinos.cn>
    bpf: Claim the per-CPU send_signal irq_work before filling it

Tal Zussman <tz2294@columbia.edu>
    btrfs: update the inode item when removing a free space inode

Tal Zussman <tz2294@columbia.edu>
    btrfs: drop the extent maps of the written part of a failed ordered extent

Viktor Menshin <ripeeerr@gmail.com>
    ALSA: hda/realtek: Fix hiss/crackle on Lenovo Xiaoxin 14 GT (17aa:3912)

Ju Nan <junan76@163.com>
    pinctrl: stm32: Fix the unit of the hwspinlock timeout

Eric Dumazet <edumazet@kernel.org>
    tcp: use the echoed source route in cookie_v4_check()

Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
    net: use the full socket in sk_mc_loop()

Haotian Zhang <vulab@iscas.ac.cn>
    ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog

Cezary Rojewski <cezary.rojewski@intel.com>
    ASoC: Intel: avs: Unprepare a stream when recovery occurs

Myeonghun Pak <mhun512@gmail.com>
    ASoC: rt5645: Shut down the button timer on removal

Honggang LI <honggangli@163.com>
    RDMA/rxe: Fix out-of-range unsigned-to-signed conversion for RDMA message in 2GiB size

Sahaj Chaudhari <sahaj123.sc@gmail.com>
    spi: omap2-mcspi: handle DMA setup failures

Zhu Ling <zhuling2709@phytium.com.cn>
    irqchip/gic: Fix UBSAN shift-out-of-bounds in GIC helpers

Pengpeng Hou <hppiscas@163.com>
    irqchip/mst-intc: Validate the DT interrupt range

David Howells <dhowells@redhat.com>
    rxrpc: Fix sendmsg length

Jiayuan Chen <jiayuan.chen@linux.dev>
    veth: clear rx queue hint in veth_xmit

Kevin Dewald <kevin@simpleble.org>
    Bluetooth: hci_event: Fix LE link drop on remote features command status

Pauli Virtanen <pav@iki.fi>
    Bluetooth: hci_sync: fix mesh adv timeout units

Chris Lu <chris.lu@mediatek.com>
    Bluetooth: btmtk: Validate the firmware layout before parsing it

Karl Mehltretter <kmehltretter@gmail.com>
    ARM: 9486/1: set !LPAE MAX_PHYSMEM_BITS to 32 and remove supersection mappings

Namhyung Kim <namhyung@kernel.org>
    perf symbol: Add missing symsrc__destroy() for libbfd

Namhyung Kim <namhyung@kernel.org>
    perf symbol: Fix symbol loading from libbfd

Abel Vesa <abel.vesa@oss.qualcomm.com>
    clk: qcom: mmcc-msm8960: Configure PLL15 only on APQ8064

Weiming Shi <bestswngs@gmail.com>
    fs/ntfs3: do not mark frame pages uptodate on read error

Yonatan Nachum <ynachum@amazon.com>
    RDMA/efa: Fix race between admin command timeout and completion

Cen Zhang <zzzccc427@gmail.com>
    ALSA: rawmidi: Drain input work before freeing the runtime

Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
    platform/x86/amd/pmc: clear devm-managed pointers on remove to prevent stale reuse

Ali Ahmet Memiş <aliamemis@disroot.org>
    ALSA: hda: intel: Don't free card in the probe work

Filipe Manana <fdmanana@suse.com>
    btrfs: defrag: fix check to see if next extent can be defragged too

Filipe Manana <fdmanana@suse.com>
    btrfs: fix off-by-one end offset check in report_setget_bounds()

Filipe Manana <fdmanana@suse.com>
    btrfs: fix incomplete iteration over fs state when logging messages

Guanghui Yang <3497809730@qq.com>
    btrfs: roll back sprout setup after device add failure

Adrián Larumbe <adrian.larumbe@collabora.com>
    drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove

Ali Ahmet Memiş <aliamemis@disroot.org>
    ALSA: control_led: Fix deadlock between sysfs writes and card disconnect

Kees Cook <kees@kernel.org>
    seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()

Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
    mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure

Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
    mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Preserve the LCPA I/O address space

Jacob Moroni <jmoroni@google.com>
    RDMA/core: Clear driver_udata before destroying objects in rdma_core

Quanye Yang <quanyeyang@proton.me>
    RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

Tony Luck <tony.luck@intel.com>
    fs/resctrl: Ensure default group reports tasks on monitor-only systems

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: fix mbssid/rnr allocation in beacon data

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: limit injected HT/VHT MCSes

Johannes Berg <johannes.berg@intel.com>
    wifi: nl80211: reject zero RNR/MBSSID elements

Haotian Zhang <vulab@iscas.ac.cn>
    cpufreq: qcom-cpufreq-hw: fix device node refcount leak in phandle parsing

Takashi Iwai <tiwai@suse.de>
    ALSA: hda: Don't free card at probe error in vga_switcheroo handler

Takashi Iwai <tiwai@suse.de>
    ALSA: hda: Use linked list for jack table

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path

Dmitry Morgun <d.morgun@ispras.ru>
    fs/ntfs3: check return values in indx_delete_entry()

Melissa Wen <mwen@igalia.com>
    drm/amd/display: copy function name into dcn_fpu trace event

Melissa Wen <mwen@igalia.com>
    drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class

Ryan Leung <untilscour@protonmail.com>
    wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()

Devin Wittmayer <lucid_duck@justthetip.ca>
    wifi: mt76: mt7921: check drv_pmctrl return in the PCIe reset path

Felix Fietkau <nbd@nbd.name>
    wifi: mt76: mt7915: guard firmware memory dump write on disabled memdump

Felix Fietkau <nbd@nbd.name>
    wifi: mt76: mt7915: unregister thermal cooling device on hwmon failure

Andrei Vagin <avagin@google.com>
    proc: report SIGEV_NONE in /proc/pid/timers if target task has died

Eric Dumazet <edumazet@kernel.org>
    ipv4: reserve one IP ID per segment for UDP GSO packets

Mike Snitzer <snitzer@kernel.org>
    pNFS/flexfiles: don't reset to MDS for v4 error when previous layout forbid it

Mike Snitzer <snitzer@kernel.org>
    pNFS/flexfiles: don't read through MDS when previous layout forbid it

Mike Snitzer <snitzer@kernel.org>
    pNFS/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS over the mdsthreshold hint

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Validate memcpy configuration

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Validate fixed physical channel indexes

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix V4B event group mapping

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix event group bounds

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix logical channel bounds check

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Reject direction changes after allocation

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Validate DMA specifier length

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix LCLA allocation order

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix failed start cleanup

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Recover coalesced cyclic callbacks

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix cyclic transfer residue

Linus Walleij <linusw@kernel.org>
    dmaengine: ste_dma40: Fix physical cyclic capability

Qing Ming <a0yami@mailbox.org>
    dlm: validate node weights before building member array

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU

Guangshuo Li <lgs201920130244@gmail.com>
    spi: bcm63xx-hsspi: Disable runtime PM on remove

Guangshuo Li <lgs201920130244@gmail.com>
    spi: fsl: unmap immr_spi_cs on remove

Nicolin Chen <nicolinc@nvidia.com>
    iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_debug: Advance the write pointer over the data written

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_debug: Do not write a partial physical block to a zoned device

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_debug: Report the residual of a write

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_debug: Enforce physical block alignment of zoned writes

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_debug: Avoid 32-bit overflow in WRITE SCATTERED offsets

Yuan Chen <chenyuan@kylinos.cn>
    bpf: Roll back freplace link state when bpf_arch_text_poke() fails

Mostafa Saleh <smostafa@google.com>
    iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs

Yuya Kusakabe <yuya.kusakabe@gmail.com>
    seg6: fix HMAC validation when an extension header precedes the SRH

Hangbin Liu <liuhangbin@gmail.com>
    ipv6: sr: restruct ifdefines

Andrea Mayer <andrea.mayer@uniroma2.it>
    seg6: factor out End lookup nexthop processing to a dedicated function

Liu Dalin <liudalin@kylinsec.com.cn>
    rtc: ftrtc010: use devm clock APIs to fix use-after-disable in remove

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Fix UAC2 mixer unit request handling

Abdifatah Suruur <suruurism@gmail.com>
    vfio/fsl-mc: prevent read-only region mappings from becoming writable

Abdifatah Suruur <suruurism@gmail.com>
    vfio/platform: prevent read-only region mappings from becoming writable

Jiale Yao <yaojiale02@163.com>
    RDMA/mlx4: Do not allow the user to write to the clock page

Venkat Rao Bagalkote <venkat88@linux.ibm.com>
    powerpc/interrupt: Use early_radix_enabled() in NMI real-mode guard

Ian Rogers <irogers@google.com>
    perf build: Clean libperf-gtk.so in 'make clean'

Ian Rogers <irogers@google.com>
    perf test code-reading: Fix duplicate kernel maps and machine leak

bui duc phuc <phucduc.bui@gmail.com>
    ASoC: mediatek: mt8192: Propagate errors in I2S DAI DAPM event handlers

Yishai Hadas <yishaih@nvidia.com>
    RDMA/mlx5: Set QP event handler before firmware QPC insertion

Phil Sutter <phil@nwl.cc>
    netfilter: nfnetlink: Fix for interrupted hook dumps

Shashank Mohan Jain <jain.sm@gmail.com>
    bitmap: bitmap_parselist(): don't wrap around on a huge group size

Shashank Mohan Jain <jain.sm@gmail.com>
    bitmap: bitmap_parselist(): reject trailing characters after group size

Shashank Mohan Jain <jain.sm@gmail.com>
    bitmap: bitmap_parse(): reject non-hex character before 8 digits

Danish Khateeb <danishkhateeb03@gmail.com>
    tools/nolibc: fix FD_SET(), FD_CLR() and FD_ISSET() on 64-bit

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    ARM: dts: qcom: msm8974: add MDSS reset

Andrei Vagin <avagin@google.com>
    x86/fpu: Fix potential underflow in xstate_calculate_size()

Paul Sajna <sajattack@postmarketos.org>
    arm64: dts: qcom: sdm845-lg: fix sdcard pinctrl nodes

Sudeep Holla <sudeep.holla@kernel.org>
    ACPI: PCC: Free channel on OpRegion deactivation

Yibo Tan <lhfff@tju.edu.cn>
    sysctl: unregister tables before freeing bitmap

Hao Sun <sunhao.th@gmail.com>
    bpf: Fix uninit read for helper mem args on partially spilled slots

Shrikanth Hegde <sshegde@linux.ibm.com>
    powerpc/ftrace: Don't restore r13 during ftrace_regs_caller

Hao Sun <sunhao.th@gmail.com>
    bpf: Fix uninit read for non-fetch atomics on partially spilled slots

Puranjay Mohan <puranjay@kernel.org>
    bpf: Look at frame 0 when telling async callback entries apart

Hui Su <sh_def@163.com>
    bpftool: Fix CPU IDs in per-CPU map output

Yuan Chen <chenyuan@kylinos.cn>
    bpf: Keep target extended until its last freplace link detaches

Myeonghun Pak <mhun512@gmail.com>
    serial: sh-sci: Unregister UART on sysfs setup failure

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    serial: txx9: Drop noop probe function and dangerous remove callback

Ahsan Atta <ahsan.atta@intel.com>
    crypto: qat - hold cfg->lock when accessing config sections

Kim Wooseok <5mghybrid@khu.ac.kr>
    wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors

Kim Wooseok <5mghybrid@khu.ac.kr>
    wifi: rtl8xxxu: unwind incomplete receive startup

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()

Adrian Hunter <adrian.hunter@intel.com>
    i3c: mipi-i3c-hci: Process multiple IBIs per interrupt

Leon Hwang <leon.hwang@linux.dev>
    bpftool: Compute map size of light skeletons at runtime

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
    interconnect: qcom: use 64-bit SMD RPM bus votes

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
    interconnect: qcom: icc-rpm: Handle icc_link_create() failures

Ahsan Atta <ahsan.atta@intel.com>
    crypto: qat - fix active_devs leak on crypto alg registration failure

Shakeel Butt <shakeel.butt@linux.dev>
    kernfs: don't repeat or skip an entry when readdir resumes

Zizhi Wo <wozizhi@huawei.com>
    md/raid5: reject a per-device size smaller than one chunk

Pengpeng Hou <pengpeng@iscas.ac.cn>
    ASoC: rt1015: make control calibration failures observable

Alison Schofield <alison.schofield@intel.com>
    cxl/port: Bound switch decoder target array access by nr_targets

Alison Schofield <alison.schofield@intel.com>
    cxl/hdm: Restore commit_end when decoder enumeration fails

Alison Schofield <alison.schofield@intel.com>
    cxl/hdm: Make switch decoder target parsing endian-safe

Alison Schofield <alison.schofield@intel.com>
    cxl/hdm: Reject switch decoder interleave ways that overflow targets

Takahiro Kuwano <takahiro.kuwano@infineon.com>
    mtd: spi-nor: spansion: Remove s25fs256s0

Baolin Liu <liubaolin@kylinos.cn>
    fs/ntfs3: update ctime only on successful setxattr

Mahe Tardy <mahe.tardy@gmail.com>
    libbpf: fix log level propagation for light skeleton loaders

Pengpeng Hou <hppiscas@163.com>
    clk: s2mps11: Propagate OF provider registration failures

André Draszik <andre.draszik@linaro.org>
    clk: s2mps11: initialise clk_hw_onecell_data::num before accessing ::hws[] in probe()

Karl Mehltretter <kmehltretter@gmail.com>
    clk: mediatek: reset: Fix device registration kernel-doc

Brian Norris <briannorris@chromium.org>
    PM: runtime: Only queue an idle check for RPM-linked suppliers

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: glue: Rearrange acpi_bind_one() to avoid breakage

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: glue: Carry out companion lookup under bus_type_sem

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: glue: Rework the success message in acpi_device_notify()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: glue: Reduce debug noise from acpi_device_notify()

Linmao Li <lilinmao@kylinos.cn>
    crypto: mxs-dcp - handle zero-length skcipher requests

Thomas Huth <thuth@redhat.com>
    crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data

Eric Dumazet <edumazet@google.com>
    sit: charge ip_tunnel_prl_entry allocations to memcg

Roland Dreier <rolanddreier@rivian.com>
    firmware: arm_scmi: Protect xfer->async_done with xfer->lock

Shakeel Butt <shakeel.butt@linux.dev>
    kernfs: fix up the unlocked attribute reads on the creation paths

Golla Nagendra <nagendra.golla@amd.com>
    dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure

Golla Nagendra <nagendra.golla@amd.com>
    dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure

Pengpeng Hou <pengpeng@iscas.ac.cn>
    ASoC: sta32x: make power restoration transactional

Leon Romanovsky <leon@kernel.org>
    RDMA/irdma: Preserve fast-registration IOVA on 32-bit

Marcel Hofmann <marcel.hofmann@ingenics-digital.com>
    remoteproc: imx_rproc: Allow mappings ending at region boundary

Dave Jiang <dave.jiang@intel.com>
    ACPI: APEI: GHES: Validate memory error section length before payload access

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: fix IEEE80211_TX_CTL_REQ_TX_STATUS mixup

Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
    wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete

Chengchang Tang <tangchengchang@huawei.com>
    RDMA/hns: Fix missing CQE when UD QP use different SL

Jingbo Xu <jefflexu@linux.alibaba.com>
    fuse: don't bump attr_version for async direct read completion

Davidlohr Bueso <dave@stgolabs.net>
    cxl/test: Map mock device nodes to an online node

Arnaldo Carvalho de Melo <acme@redhat.com>
    perf jitdump: Free event in jit_repipe_code_move()

Tapio Reijonen <tapio.reijonen@vaisala.com>
    gpio: pcf857x: implement get_direction()

Darren Carreras <carrerasdarren@gmail.com>
    libbpf: Avoid overflow in BTF.ext bounds check

Eric Dumazet <edumazet@kernel.org>
    inet: frags: bound the wmem charge of the socket completing a reassembly

Karl Mehltretter <kmehltretter@gmail.com>
    ocfs2/cluster: hold a reference on the heartbeat thread

Marc Zyngier <maz@kernel.org>
    KVM: arm64: vgic: Stop the target vcpu when disabling LPIs

Hui Su <sh_def@163.com>
    perf evsel: Restrict incremental open error unwind

Matthias Goergens <matthias.goergens@gmail.com>
    udf: check the unallocated space table when it is loaded

Yilin Zhang <yilinzhang@moonshot.ai>
    mptcp: do not use Fast Open on MP_JOIN subflows

Josef Bacik <josef@toxicpanda.com>
    mm/userfaultfd: wake all waiters on unregister

Cunhao Lu <1579567540@qq.com>
    can: skb: make echo skb freeing safe in any IRQ context

Daejun Park <daejun7.park@samsung.com>
    xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks

Amir Goldstein <amir73il@gmail.com>
    fs: don't fail __d_obtain_alias() for unlinked inodes

Georgia Garcia <georgia.garcia@canonical.com>
    apparmor: fix profile leak when a policy load fails

Sinan Turunc <enscrpt@pm.me>
    ALSA: ua101: Bound packet copies by the PCM buffer size

Josef Bacik <josef@toxicpanda.com>
    mm/hugetlb: don't clear the resv_map of a VMA whose lock is held

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: bsg: Complete the job on error

Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
    hwmon: (coretemp) Return -ENODATA for invalid temperature readings

Nanzhe Zhao <zhaonanzhe@xiaomi.com>
    f2fs: read i_size once in f2fs_vm_page_mkwrite

Martin Fuzzey <martin.fuzzey@flowbird.group>
    serial: sc16is7xx: fix data corruption due to unexpected xon/xoff

Ridong Chen <chenridong@xiaomi.com>
    mm/page_counter: avoid integer overflow in effective_protection()

Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
    mm/page_counter: move calculating protection values to page_counter

Haifeng Xu <haifeng.xu@shopee.com>
    mm/memcontrol: fix typo in comment

Jiayuan Chen <jiayuan.chen@linux.dev>
    mm/memcontrol: fix data-race on reading jiffies_64

Guangshuo Li <lgs201920130244@gmail.com>
    crypto: omap-des - fix crypto engine cleanup

Balakrishnan Sambath <balakrishnan.s@microchip.com>
    media: microchip-isc: disable histogram and flush AWB work on teardown

Amir Goldstein <amir73il@gmail.com>
    fs: make sure to call fsnotify_inoderemove() only once when inode is dead

Sean Christopherson <seanjc@google.com>
    KVM: VMX: Formally define KVM's "0xdead" exit reason used for failed VM-Enter

Sean Christopherson <seanjc@google.com>
    x86/cpuid: Mark CPUID function 0x23 as being indexed

David Howells <dhowells@redhat.com>
    rxrpc: Fix lack of short-send handling in rxrpc_kernel_send_data()

Abdifatah Suruur <suruurism@gmail.com>
    smb: client: reject short SESSION_SETUP responses

Diego Oliva <diego@bynar.io>
    smb: client: reject FIND data areas that run past the received response

Paulo Alcantara <pc@manguebit.org>
    smb: client: reclaim credits for decrypted reads with no matching mid

Vernon Yang <yanglincheng@kylinos.cn>
    mm: khugepaged: fix folio is used after pte_unmap_unlock()

Fan Wu <fanwu01@zju.edu.cn>
    media: marvell: mcam: stop DMA and cancel s_bh_work before freeing DMA buffers

Josef Bacik <josef@toxicpanda.com>
    mm/hugetlb: fix use-after-free of a new anon folio

Aamir Ahmed <elb12345@hotmail.co.uk>
    ksmbd: deny access for an empty DACL instead of granting the request

Mario Peter <mario.peter@leica-geosystems.com>
    driver core: take parent lock in async device attach

Johan Hovold <johan@kernel.org>
    driver core: take parent lock on deferred probe

Christian Brauner <brauner@kernel.org>
    coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps

Christian Brauner <brauner@kernel.org>
    ptrace: refuse to change the signal mask of a user worker

Mike Christie <michael.christie@oracle.com>
    fork/vm: Move common PF_IO_WORKER behavior to new flag

Mike Christie <michael.christie@oracle.com>
    kernel: Make io_thread and kthread bit fields

Jan Beulich <jbeulich@suse.com>
    Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()

Jude Gyimah <jude.gyimah87@gmail.com>
    ALSA: aw2-alsa: select SND_PCM

Guixiong Wei <weiguixiong@bytedance.com>
    KEYS: do not let an unmatched key decide the search result

Manuel Ebner <manuelebnerli@mailbox.org>
    docs, kprobes: Fix bracket

Wenwen Fu <wenwfu@qti.qualcomm.com>
    tracing: skip boot kprobe setup when no events were requested

Jiahao Xu <xujiahao@cmss.chinamobile.com>
    net: usb: cdc_ncm: don't underflow the NDP room check

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    amt: use ipv6_hdr() in amt_mldv1_leave_handler()

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().

Junyoung Jang <graypanda.inzag@gmail.com>
    igmp: use the joined device when leaving a multicast group

Ofri Zangi <ofriz@xsightlabs.com>
    tls: fix async encryption race on weakly ordered architectures

Kalpesh Solanki <skalpesh942@gmail.com>
    tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK

Avi Weiss <thnkslprpt@gmail.com>
    net: ena: avoid RX copybreak for multi-descriptor packets

Breno Leitao <leitao@debian.org>
    net: ena: Keep the RX buffer mapped if skb allocation fails

Omar Ramadan <omar@blockcast.net>
    amt: tear down every amt device on an unregistering lower

LiangCheng Wang <zaq14760@gmail.com>
    ASoC: max98090: keep the MIC boost across mic input power-up

Kavitha Daula <kavi@edera.dev>
    xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()

Pengpeng Hou <hppiscas@163.com>
    drm/bridge: sii902x: validate I2S data lane values

Kyle Zeng <kylebot@openai.com>
    udp: check frag_list IP family before using skb_segment_list()

Anandu Padinhare <Anandu.Padinhare@electrifex.com>
    net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path

Eric Dumazet <edumazet@kernel.org>
    net: gro: compare skb->protocol in gro_list_prepare()

Eric Dumazet <edumazet@google.com>
    net: gro: no longer use skb_vlan_tag_present()

Eric Dumazet <edumazet@google.com>
    net: remove skb->vlan_present

Eric Dumazet <edumazet@kernel.org>
    udp: do not use a cross-family sk_rx_dst in early demux

Eric Dumazet <edumazet@kernel.org>
    fou: gue: check IP version of held packets for direct IP encapsulation

Yuho Choi <oss.patchbox@gmail.com>
    ptp: kvm: x86: Leak clock_pair page if changing its encryption fails

Chase Hiltz <me@chasehil.tz>
    ipv4: route: don't blackhole in-use routes when retiring fnhe routes

Umang Pokhriyal <umangpokhriyall@gmail.com>
    tun: delete the flow entries of the moved queue on detach

Eric Dumazet <edumazet@kernel.org>
    bonding: fix slave_cnt leak on XDP enslave failure

Kyle Zeng <kylebot@openai.com>
    ipvlan: make outbound skb headers writable

Kyle Zeng <kylebot@openai.com>
    net: require a full socket in sock_confirm_neigh()

Kyle Zeng <kylebot@openai.com>
    net: protect negative destination advice with RCU

Mark Bloch <mbloch@nvidia.com>
    net/mlx5: Lag, free steering resources on LAG destroy failure

Li RongQing <lirongqing@baidu.com>
    team: fix promisc/allmulti leak in team_port_add error path

Nikola Z. Ivanov <zlatistiv@gmail.com>
    team: Add matching error label for failed action

Yaroslav Dudkov <aroslavdudkov622@gmail.com>
    ipv6: ignore link state in gateway check

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Remove gc_in_progress check in unix_peek_fpl().

Avi Weiss <thnkslprpt@gmail.com>
    SUNRPC: Balance queue accounting when relocating a task

Avi Weiss <thnkslprpt@gmail.com>
    SUNRPC: Balance switch queue length on transport removal

Avi Weiss <thnkslprpt@gmail.com>
    SUNRPC: preserve timeout policy when cloning clients

Avi Weiss <thnkslprpt@gmail.com>
    SUNRPC: wake poll waiters when an empty pipe is unlinked

Avi Weiss <thnkslprpt@gmail.com>
    NFS: restore directory index when resuming readdir

Anna Schumaker <Anna.Schumaker@Netapp.com>
    NFS: Convert the readdir array-of-pages into an array-of-folios

Fabio M. De Francesco <fmdefrancesco@gmail.com>
    fs/nfs: Replace kmap_atomic() with kmap_local_page() in dir.c

Avi Weiss <thnkslprpt@gmail.com>
    NFS: Fix inverted cross-directory rename check

Avi Weiss <thnkslprpt@gmail.com>
    NFSv4.1: retain MDS I/O until both thresholds are met

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: of: return -ENOENT from of_gpio_count() stub

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    tracing/probes: bound symstr stores to reserved length

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: fix MODE SELECT handling of data after the mode page

Alexei Starovoitov <ast@kernel.org>
    ipv6: Check the Home Address option again before its address is used

Jiapeng Chong <jiapeng.chong@linux.alibaba.com>
    ipv6: ICMPV6: Use swap() instead of open coding it

Eric Dumazet <edumazet@kernel.org>
    calipso: do not charge request socket options to the listener

Prathamesh Deshpande <prathameshdeshpande7@gmail.com>
    net/mlx5e: IPoIB, Fix QPN lookup race

Kyle Pepper <cochcoder@proton.me>
    Bluetooth: reject invalid LE supervision timeout relationships

Christian Loehle <christian.loehle@arm.com>
    cpufreq: Serialize global boost updates

Christian Loehle <christian.loehle@arm.com>
    cpufreq: Preserve global boost state on failed updates

Lifeng Zheng <zhenglifeng1@huawei.com>
    cpufreq: Return -EOPNOTSUPP if no policy supports boost

Viresh Kumar <viresh.kumar@linaro.org>
    cpufreq: Force sync policy boost with global boost on sysfs update

Sandipan Das <sandipan.das@amd.com>
    perf/x86/amd/uncore: Avoid context migration from non-owners

Sandipan Das <sandipan.das@amd.com>
    perf/x86/amd/uncore: Move discovery and registration

Peter Zijlstra <peterz@infradead.org>
    locking/osq: Fix unlink queue corruption

Peter Zijlstra <peterz@infradead.org>
    locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering

David Laight <David.Laight@ACULAB.COM>
    locking/osq_lock: Clarify osq_wait_next() calling convention

Eric Dumazet <edumazet@kernel.org>
    tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND

Hui Su <sh_def@163.com>
    sched/pelt: Fix u32 truncation of the PELT period count

Hungyu Lin <dennylin0707@gmail.com>
    vfs: preserve subsecond timestamps at filesystem time limits

Florian Fainelli <f.fainelli@gmail.com>
    MIPS: SB1250: Validate and update IRQ affinity

Florian Fainelli <f.fainelli@gmail.com>
    MIPS: Alchemy: Save the Ethernet address before reusing PROM memory

Rosen Penev <rosenp@gmail.com>
    MIPS: Avoid dead code/data elimination when using recordmcount

Eric Dumazet <edumazet@kernel.org>
    tcp: ipv6: free ireq->ipv6_opt after an RCU grace period

Florian Westphal <fw@strlen.de>
    netfilter: nat: zero newrange before filling it in

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload

Joas Antonio dos Santos <joasantonio108@gmail.com>
    netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()

Fernando Fernandez Mancera <fmancera@suse.de>
    netfilter: x_tables: check target name before accessing verdict

Laveesh Bansal <laveeshb@laveeshbansal.com>
    netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()

Cheng Yongkang <teel4res@gmail.com>
    net: bridge: disable MRP ports before the FDB flush in del_nbp()

Kyle Zeng <kylebot@openai.com>
    ip6mr: Serialize multicast router socket ownership

Timur Stukan <timur.stukan.linux@gmail.com>
    bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up

Colton Pawielski <colton.pawielski@gmail.com>
    net: 8139cp: keep Rx masked while NAPI is scheduled

Michał Kopeć <michal.kopec@3mdeb.com>
    ALSA: hda/core: Stop capability walk on empty capability header

Frederic Konrad <fkonrad@amd.com>
    spi: cadence-quadspi: Fix race between DMA completion and transfer start

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: Fix not updating of hdev->commands[] after reset

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: restore the NSP IMP port 2 Gbps mode

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: Force flow control for BCM5301X CPU port(s)

Florian Fainelli <florian.fainelli@broadcom.com>
    net: ethernet: bgmac: preserve forced 2.5 Gbps link speed

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Clear request identifiers on incoming LE connections

Zijun Hu <zijun.hu@oss.qualcomm.com>
    Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path

Richard Fitzgerald <rf@opensource.cirrus.com>
    ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()

Sasha Levin <sashal@kernel.org>
    ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()

Sasha Levin <sashal@kernel.org>
    ACPI: scan: Print the offline failure message in acpi_bus_offline()

Richard Fitzgerald <rf@opensource.cirrus.com>
    firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path

Mario Limonciello <mario.limonciello@amd.com>
    drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence

Kuniyuki Iwashima <kuniyu@google.com>
    ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().

Zhou Minqiang <zhouminqiang2@huawei.com>
    PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove

Avi Weiss <thnkslprpt@gmail.com>
    net: skbuff: reject zero MPLS TTL before decrementing

Guillaume Nault <gnault@redhat.com>
    tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.

Chris Mason <mason@kernel.org>
    nvmet-rdma: disconnect a queue on device removal

Bjorn Helgaas <bhelgaas@google.com>
    nvme: fix various comment typos

Chris Mason <mason@kernel.org>
    nvmet-rdma: queue the release work under the mutex

Chris Mason <mason@kernel.org>
    nvmet-rdma: take a device off the list last

Josef Bacik <josef@toxicpanda.com>
    nvmet-tcp: limit the connections accepted per work run

Chris Mason <mason@kernel.org>
    nvmet-rdma: disconnect only established queues

Alexander Goodkind <alex@goodkind.io>
    net: ethernet: mediatek: preserve sibling PPE bindings

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: Enable IGMP and MLD control packet CPU copies

Kyle Zeng <kylebot@openai.com>
    tcp: wait for TIME_WAIT teardown before freeing per-netns ehash

Niklas Cassel <cassel@kernel.org>
    null_blk: don't finish zones to set them read-only or offline

Niklas Cassel <cassel@kernel.org>
    null_blk: fix opening closed zones at the active zone limit

Nguyen Dinh Phi <phind.uet@gmail.com>
    vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT

Zizhi Wo <wozizhi@huawei.com>
    block: partitions: reject GPT entries with starting_lba > ending_lba

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vhost: reject backend enable without a kick file

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vhost-scsi: reject delayed virtqueue setup

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vhost-scsi: validate event queue descriptor direction

Eric Dumazet <edumazet@kernel.org>
    soreuseport: annotate data-races around reuse->socks[] and num_socks

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    ksmbd: require NUL-terminated EA names

Aaditya Kansal <aadityakansal390@gmail.com>
    ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_core: Initialize advertising RPA work only once

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Copy the resolving-list IRK under RCU

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_core: Keep link-key filtering inside RCU

Tobias Wilken <tooangel@tooangel.de>
    Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller

Shuai Zhang <shuai.zhang@oss.qualcomm.com>
    Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Protect resolving-list lookups

Kevin Dewald <kevin@simpleble.org>
    Bluetooth: hci_event: Clear explicit connect state on LE connection

Catherine L <catherine.l@intel.com>
    Bluetooth: btintel: fix buffer over-read in fw payload

Binbin Deng <18983559317@163.com>
    Bluetooth: hci_core: Initialize LTK before publication

Binbin Deng <18983559317@163.com>
    Bluetooth: hci_core: Initialize link key before publication

Binbin Deng <18983559317@163.com>
    Bluetooth: hci_core: Initialize IRK before publication

Jerome Brunet <jbrunet@baylibre.com>
    ASoC: meson: axg-fifo: request the irq with the clock enabled

Bryam Vargas <hexlabsecurity@proton.me>
    net/iucv: take a private, writable frame before rewriting it in place

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    gpio: mpc8xxx: Fix potential use-after-free of IRQ domain

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: mpc8xxx: use a helper variable to store the address of pdev->dev

Martyn Welch <martyn.welch@collabora.com>
    gpio: mpc8xxx: Add wake on GPIO support

Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
    gpio: mpc8xxx: Convert to platform remove callback returning void

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5/lan969x: release the in-flight slot of a stale TX skb

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI

Rob Herring (Arm) <robh@kernel.org>
    regulator: qcom_spmi: Drop unnecessary of_find_property() call

Yuho Choi <oss.patchbox@gmail.com>
    virtio_blk: Reset device on probe error paths after DRIVER_OK

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vhost: reject invalid IOTLB update permissions

Xiang Mei <xmei5@asu.edu>
    vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()

Jia Jia <physicalmtea@gmail.com>
    vhost-scsi: preserve event ordering

Alex Austin <alex.austin@amd.com>
    sfc: ptp: avoid racing PPS timestamp updates

Alex Austin <alex.austin@amd.com>
    sfc: ptp: serialize host and MC synchronization transactions

Alex Austin <alex.austin@amd.com>
    sfc: ptp: drop the stale frequency reset in efx_ptp_start()

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: copy XDP metadata in AF_XDP zero-copy RX

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: drop split frames on AF_XDP zero-copy RX

Furong Xu <0x1207@gmail.com>
    net: stmmac: Set dma_sync_size to zero for discarded frames

Eric Dumazet <edumazet@kernel.org>
    tcp: do not let tcp_collapse() drive sk_forward_alloc negative

Yuqiang Sun <izaiahsun@gmail.com>
    bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom

Rosen Penev <rosenp@gmail.com>
    spi: acpi: only look up the IRQ of confirmed SPI devices

Alban Bedel <alban.bedel@lht.dlh.de>
    spi: Fix ACPI SPI resources using relative path

Chris Mason <mason@kernel.org>
    bpf: Check the offset in bpf_skb_generic_{push,pop}()

Chris Mason <mason@kernel.org>
    bpf: Move the transport header with the moved headers

Alexei Starovoitov <ast@kernel.org>
    bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol

Alexei Starovoitov <ast@kernel.org>
    bpf: Reset skb->cb after an lwt prog pushes an IP header

Guillaume Nault <gnault@redhat.com>
    ipv4: Convert ip_route_input_noref() to dscp_t.

Ido Schimmel <idosch@nvidia.com>
    ipv4: Unmask upper DSCP bits in input route lookup

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()

Chris Mason <mason@kernel.org>
    bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't look for the SRH again in the End.BPF helpers

Chris Mason <mason@kernel.org>
    bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()

Chris Mason <mason@kernel.org>
    bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS

Hongjian Dai <daihongjian@kylinsec.com.cn>
    spi: pic32-sqi: fail transfer when the BD ring is exhausted

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: reject attaching bearer of different media to the same occupied device

Jia Jia <physicalmtea@gmail.com>
    scsi: target: Validate REGISTER AND MOVE TransportID length

James Hilliard <james.hilliard1@gmail.com>
    ptp: vclock: serialize extended samples with counter updates

James Hilliard <james.hilliard1@gmail.com>
    ptp: vclock: propagate physical clock sampling errors

Jeongjun Park <aha310510@gmail.com>
    ptp: prevent possible ABBA deadlock in ptp_clock_freerun()

James Hilliard <james.hilliard1@gmail.com>
    ptp: unwind partially completed virtual clock creation

James Hilliard <james.hilliard1@gmail.com>
    ptp: drain virtual clock sysfs operations before unregistering children

Thomas Fourier <fourier.thomas@gmail.com>
    btrfs: zoned: fix double free of bitmaps on clone failure

Filipe Manana <fdmanana@suse.com>
    btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing

guolingxing <guolingxing@tju.edu.cn>
    btrfs: verity: propagate orphan insertion errors when enabling verity

Avi Weiss <thnkslprpt@gmail.com>
    gpio: omap: Propagate runtime PM failures in probe and request

Andrea Mayer <andrea.mayer@uniroma2.it>
    seg6: fix transport header for inner IPv4 with IP options

Filippo Falezza <effeffe99@gmail.com>
    wifi: ath10k: Stop unanswered temperature reads

Matthew Whitehead <tedheadster@gmail.com>
    scsi: aha1542: Remove unneeded scsi_dma_unmap() call

Imre Kaloz <kaloz@kernel.org>
    scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts

Mehmet Fide <mehmet.fide@screeningeagle.com>
    wifi: ath9k_htc: start ANI when an AP interface begins to beacon

Deepanshu Kartikey <kartikey406@gmail.com>
    batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Shubham Antil <shubham@octane.security>
    xfrm: zero-initialise km_event in the replay-notify path

Haobin Wu <853555@gmail.com>
    9p: skip intermediate directory entry name copy in p9dirent_read()

Eric Van Hensbergen <ericvh@kernel.org>
    fs/9p: rework qid2ino logic

Eric Van Hensbergen <ericvh@kernel.org>
    fs/9p: switch vfsmount to use v9fs_get_new_inode

Feng Ning <feng@innora.ai>
    staging: media: atomisp: use array3_size() for overflow-safe allocation

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    Input: destroy force-feedback device on input unregistration

Cheng Yongkang <teel4res@gmail.com>
    io_uring/rsrc: keep the old file when a file update fails

Yang Xiuwei <yangxiuwei@kylinos.cn>
    io_uring/rw: fail soft links on IOPOLL short or error IO

Yang Xiuwei <yangxiuwei@kylinos.cn>
    io_uring: fail soft links on negative IOU_COMPLETE results

Jens Axboe <axboe@kernel.dk>
    io_uring: enable toggle of iowait usage when waiting on CQEs

Hui Peng <benquike@gmail.com>
    udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()

Jan Kara <jack@suse.cz>
    udf: validate VAT inode size for old VAT format

Lance Yang <lance.yang@linux.dev>
    mm/ksm: fix userfaultfd protection during merge and unmerge

David Hildenbrand <david@redhat.com>
    mm/ksm: fix KSM COW breaking with userfaultfd-wp via FAULT_FLAG_UNSHARE

David Hildenbrand <david@redhat.com>
    mm/ksm: simplify break_ksm() to not rely on VM_FAULT_WRITE

Chris Mason <clm@meta.com>
    SUNRPC: svcauth_gss: enforce krb5 token minimum length

Sasha Levin <sashal@kernel.org>
    Revert "SUNRPC: Convert unwrap_priv_data() to use xdr_stream"

Sasha Levin <sashal@kernel.org>
    Revert "SUNRPC: svcauth_gss: enforce krb5 token minimum length"

Zizhi Wo <wozizhi@huawei.com>
    fs: aio: reject partial mremap to avoid Null-pointer-dereference error

Pengpeng Hou <hppiscas@163.com>
    irqchip/sifive-plic: Avoid signed shift in interrupt enable mask

Johannes Weiner <hannes@cmpxchg.org>
    mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES

Sasha Levin <sashal@kernel.org>
    bpf: Drop inet_conn_established from lsm sleepable hooks

Bas Nieuwenhuizen <bas@basnieuwenhuizen.nl>
    drm/amdgpu: Check cs flags.

Chris Mason <mason@kernel.org>
    mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nft_ct: move custom expectation support to helper

Florian Westphal <fw@strlen.de>
    netfilter: nft_ct: expectation timeouts are passed in milliseconds

Cheng Xu <chengyou@linux.alibaba.com>
    RDMA/erdma: Use IRQ-safe XArray helpers for QP and CQ tables


-------------

Diffstat:

 .../bindings/iio/adc/aspeed,ast2600-adc.yaml       |  17 +
 Documentation/hwmon/coretemp.rst                   |   3 +
 Documentation/networking/rxrpc.rst                 |   8 +-
 Documentation/networking/tls-offload.rst           |  16 +-
 Documentation/trace/boottime-trace.rst             |   8 +-
 Documentation/trace/kprobes.rst                    |   2 +-
 Makefile                                           |   4 +-
 arch/arc/include/asm/io.h                          |  13 +-
 arch/arm/boot/dts/qcom-msm8974.dtsi                |   3 +
 arch/arm/include/asm/domain.h                      |  17 -
 arch/arm/include/asm/memory.h                      |   4 +-
 arch/arm/include/asm/pgtable-2level-hwdef.h        |   1 -
 arch/arm/include/asm/pgtable-2level.h              |   7 -
 arch/arm/include/asm/sparsemem.h                   |   4 +
 arch/arm/kernel/efi.c                              |  14 +
 arch/arm/mm/Kconfig                                |   7 -
 arch/arm/mm/ioremap.c                              |  53 +-
 arch/arm/mm/mmu.c                                  |  76 +--
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi     |  13 +-
 arch/arm64/kernel/ptrace.c                         |   8 +-
 arch/arm64/kvm/vgic/vgic-mmio-v3.c                 |  10 +
 arch/mips/Kconfig                                  |   2 +-
 arch/mips/alchemy/common/prom.c                    |  23 +-
 arch/mips/sibyte/sb1250/irq.c                      |   3 +
 arch/parisc/kernel/entry.S                         |   4 -
 arch/parisc/kernel/ftrace.c                        |   2 +-
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/powerpc/include/asm/hw_irq.h                  |   2 +-
 arch/powerpc/include/asm/interrupt.h               |   5 +-
 arch/powerpc/kernel/eeh.c                          |   6 +-
 arch/powerpc/kernel/module_32.c                    |   3 +
 arch/powerpc/kernel/trace/ftrace_mprofile.S        |   6 +
 arch/powerpc/kernel/watchdog.c                     |   3 +
 arch/powerpc/kvm/book3s_64_mmu_hv.c                |  33 +-
 arch/powerpc/kvm/book3s_hv.c                       |   2 +
 arch/powerpc/kvm/book3s_hv_nested.c                |  34 +-
 arch/powerpc/kvm/book3s_xive.c                     |   5 +-
 arch/powerpc/xmon/xmon.c                           |   3 +-
 arch/riscv/kernel/efi.c                            |   2 +-
 arch/s390/appldata/appldata_base.c                 |  12 +-
 arch/sparc/net/bpf_jit_comp_32.c                   |  10 +-
 arch/x86/events/amd/uncore.c                       | 570 +++++++++++++--------
 arch/x86/include/asm/cpuid.h                       |   1 +
 arch/x86/include/asm/vmx.h                         |   8 +
 arch/x86/kernel/apic/msi.c                         |   2 +-
 arch/x86/kernel/cpu/mce/core.c                     |  18 +-
 arch/x86/kernel/cpu/resctrl/rdtgroup.c             |   3 +-
 arch/x86/kernel/fpu/xstate.c                       |   8 +-
 arch/x86/kernel/ldt.c                              |  12 +-
 arch/x86/kvm/vmx/vmx.c                             |   4 +-
 block/blk-cgroup.c                                 |  14 +-
 block/blk-cgroup.h                                 |   6 +-
 block/blk-iocost.c                                 | 112 +++-
 block/blk-iolatency.c                              |   3 +-
 block/blk-mq.c                                     |  10 +-
 block/blk-throttle.c                               |  18 +
 block/partitions/efi.c                             |   1 +
 crypto/essiv.c                                     |   2 +-
 drivers/acpi/acpi_pcc.c                            |  13 +
 drivers/acpi/apei/ghes.c                           |  41 ++
 drivers/acpi/device_pm.c                           |  23 +-
 drivers/acpi/glue.c                                | 140 +++--
 drivers/acpi/scan.c                                | 108 +++-
 drivers/ata/libata-scsi.c                          |  31 +-
 drivers/base/base.h                                |   1 +
 drivers/base/bus.c                                 |  28 +-
 drivers/base/dd.c                                  |  86 ++--
 drivers/base/power/runtime.c                       |  14 +-
 drivers/base/swnode.c                              |   7 +-
 drivers/block/drbd/drbd_main.c                     |   1 +
 drivers/block/null_blk/zoned.c                     |  48 +-
 drivers/block/virtio_blk.c                         |   1 +
 drivers/block/zram/zram_drv.c                      | 144 +++---
 drivers/bluetooth/btintel.c                        |  24 +-
 drivers/bluetooth/btmtk.c                          |  74 ++-
 drivers/bluetooth/btusb.c                          |  10 +-
 drivers/bluetooth/hci_h5.c                         |   5 +-
 drivers/bluetooth/hci_qca.c                        |   6 +
 drivers/bluetooth/hci_serdev.c                     |   9 +-
 drivers/bluetooth/hci_uart.h                       |  12 +-
 drivers/char/tpm/eventlog/acpi.c                   |   4 +-
 drivers/char/tpm/eventlog/tpm1.c                   |   7 +
 drivers/char/tpm/tpm-dev-common.c                  |  12 +-
 drivers/clk/clk-s2mps11.c                          |  15 +-
 drivers/clk/mediatek/reset.h                       |   6 +-
 drivers/clk/qcom/mmcc-msm8960.c                    |   3 +-
 drivers/comedi/drivers/addi_apci_1500.c            |   2 +-
 drivers/comedi/drivers/comedi_bond.c               |  24 +-
 drivers/comedi/drivers/ni_660x.c                   |   3 +-
 drivers/comedi/drivers/ni_tio.c                    |   2 +-
 drivers/comedi/drivers/vmk80xx.c                   |  25 +-
 drivers/cpufreq/acpi-cpufreq.c                     |   9 +-
 drivers/cpufreq/cppc_cpufreq.c                     |  14 +-
 drivers/cpufreq/cpufreq.c                          | 147 ++++--
 drivers/cpufreq/intel_pstate.c                     |  40 +-
 drivers/cpufreq/qcom-cpufreq-hw.c                  |   3 +
 drivers/crypto/caam/caampkc.c                      |  75 ++-
 drivers/crypto/inside-secure/safexcel_hash.c       |   3 +
 drivers/crypto/mxs-dcp.c                           |   3 +
 drivers/crypto/omap-des.c                          |   2 +
 drivers/crypto/qat/qat_common/adf_cfg.c            |  49 +-
 drivers/crypto/qat/qat_common/adf_init.c           |  25 +-
 drivers/crypto/qat/qat_common/qat_algs.c           |  15 +-
 drivers/crypto/qat/qat_common/qat_asym_algs.c      |  26 +-
 drivers/cxl/core/hdm.c                             |  57 ++-
 drivers/cxl/core/port.c                            |  22 +-
 drivers/cxl/cxl.h                                  |   2 +
 drivers/dma/idxd/cdev.c                            |   1 +
 drivers/dma/sh/rcar-dmac.c                         |   4 +-
 drivers/dma/ste_dma40.c                            | 367 ++++++++++---
 drivers/dma/ste_dma40_ll.c                         |   8 +-
 drivers/dma/ste_dma40_ll.h                         |   4 +-
 drivers/dma/stm32-mdma.c                           |   1 +
 drivers/dma/xilinx/zynqmp_dma.c                    |  19 +-
 drivers/edac/i5000_edac.c                          |   4 +-
 drivers/firmware/arm_scmi/common.h                 |  22 +
 drivers/firmware/arm_scmi/driver.c                 |  34 +-
 drivers/firmware/arm_scmi/notify.c                 |   4 +-
 drivers/firmware/arm_scmi/protocols.h              |   9 +-
 drivers/firmware/cirrus/cs_dsp.c                   |   6 +
 drivers/gpio/gpio-brcmstb.c                        |   1 +
 drivers/gpio/gpio-davinci.c                        |   4 +-
 drivers/gpio/gpio-mpc8xxx.c                        |  97 ++--
 drivers/gpio/gpio-mvebu.c                          |  24 +-
 drivers/gpio/gpio-omap.c                           |  13 +-
 drivers/gpio/gpio-pcf857x.c                        |  15 +-
 drivers/gpio/gpio-rockchip.c                       |  15 +-
 drivers/gpio/gpio-sodaville.c                      |   9 +-
 drivers/gpio/gpio-virtio.c                         |  13 +-
 drivers/gpio/gpiolib-of.h                          |   2 +-
 drivers/gpio/gpiolib.c                             |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c   |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c             |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c            |  33 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |   7 +-
 drivers/gpu/drm/amd/amdgpu/soc21.c                 |   3 +
 drivers/gpu/drm/amd/amdgpu/vcn_v4_0.c              |  15 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |   7 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_trace.h    |  62 ++-
 .../drm/amd/display/modules/freesync/freesync.c    |  12 +-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    |  14 +-
 drivers/gpu/drm/amd/pm/swsmu/smu11/smu_v11_0.c     |  20 +-
 drivers/gpu/drm/bridge/sii902x.c                   |   8 +-
 drivers/gpu/drm/gud/gud_drv.c                      |  13 +-
 drivers/gpu/drm/i915/i915_vma.c                    |   2 +-
 drivers/gpu/drm/i915/i915_vma_types.h              |   3 +
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |  49 +-
 drivers/gpu/drm/panfrost/panfrost_drv.c            |  11 +
 drivers/gpu/drm/radeon/radeon_atombios.c           |  22 +-
 drivers/gpu/drm/radeon/radeon_atpx_handler.c       |  13 +-
 drivers/gpu/drm/vc4/vc4_bo.c                       |  43 +-
 drivers/gpu/drm/vc4/vc4_drv.h                      |  15 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |  20 +-
 drivers/gpu/drm/vc4/vc4_validate.c                 |  15 +-
 drivers/gpu/drm/vc4/vc4_validate_shaders.c         |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            | 200 ++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |  11 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   5 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c            |   4 +
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h         |  13 +-
 drivers/hid/hid-letsketch.c                        |  21 +-
 drivers/hid/hid-sensor-custom.c                    | 133 +++--
 drivers/hid/hid-sensor-hub.c                       |  27 +-
 drivers/hid/hid-vivaldi-common.c                   |  91 ++--
 drivers/hwmon/ads7871.c                            |   4 +-
 drivers/hwmon/aht10.c                              |   2 +-
 drivers/hwmon/coretemp.c                           |  20 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   3 +
 drivers/hwmon/max31760.c                           |  12 +-
 drivers/hwmon/nct6775-core.c                       |  16 +-
 drivers/hwmon/scmi-hwmon.c                         |  12 +-
 drivers/hwmon/sht3x.c                              |   4 +-
 drivers/hwmon/sy7636a-hwmon.c                      |   2 +-
 drivers/hwmon/w83791d.c                            |   4 +-
 drivers/hwmon/w83792d.c                            |   4 +-
 drivers/i3c/master/mipi-i3c-hci/dma.c              |  40 +-
 drivers/iio/accel/kxsd9.c                          |   2 +-
 drivers/iio/addac/ad74413r.c                       |   2 +-
 drivers/iio/afe/iio-rescale.c                      |   3 +-
 drivers/iio/chemical/atlas-ezo-sensor.c            |   3 -
 .../iio/common/hid-sensors/hid-sensor-attributes.c |  14 +-
 drivers/iio/common/scmi_sensors/scmi_iio.c         |  27 +-
 drivers/iio/dac/mcp4725.c                          |   2 +
 drivers/iio/frequency/admv1013.c                   |  10 +-
 drivers/iio/gyro/bmg160_core.c                     |   2 +-
 drivers/iio/humidity/am2315.c                      |  12 +-
 drivers/iio/humidity/hid-sensor-humidity.c         |  14 +-
 drivers/iio/imu/inv_icm42600/inv_icm42600_buffer.c |  24 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c         |  77 ++-
 drivers/iio/imu/kmx61.c                            |   2 +-
 drivers/iio/industrialio-trigger.c                 |   4 +-
 drivers/iio/light/tsl2591.c                        |  32 +-
 drivers/iio/light/vcnl4035.c                       |   4 +-
 drivers/iio/magnetometer/mmc35240.c                |   3 +-
 drivers/iio/proximity/sx9324.c                     |  13 +-
 drivers/iio/proximity/sx9360.c                     |  30 +-
 drivers/iio/proximity/sx9500.c                     |   6 +
 drivers/iio/temperature/hid-sensor-temperature.c   |  14 +-
 drivers/infiniband/core/rdma_core.c                |   2 +
 drivers/infiniband/hw/efa/efa_com.c                |  28 +-
 drivers/infiniband/hw/erdma/erdma_main.c           |   4 +-
 drivers/infiniband/hw/erdma/erdma_verbs.c          |  16 +-
 drivers/infiniband/hw/hns/hns_roce_device.h        |   1 +
 drivers/infiniband/hw/hns/hns_roce_hw_v2.c         |  15 +-
 drivers/infiniband/hw/irdma/ctrl.c                 |   6 +-
 drivers/infiniband/hw/irdma/type.h                 |   4 +-
 drivers/infiniband/hw/irdma/verbs.c                |   3 +-
 drivers/infiniband/hw/mlx4/main.c                  |   4 +
 drivers/infiniband/hw/mlx5/devx.c                  |   6 +-
 drivers/infiniband/hw/mlx5/fs.c                    |   3 +
 drivers/infiniband/hw/mlx5/mr.c                    |   6 +-
 drivers/infiniband/hw/mlx5/qp.c                    |  22 +-
 drivers/infiniband/hw/mlx5/qpc.c                   |  10 +
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_qp.c       |   6 +-
 drivers/infiniband/hw/vmw_pvrdma/pvrdma_srq.c      |   3 +-
 drivers/infiniband/sw/rxe/rxe_loc.h                |   4 +-
 drivers/infiniband/sw/rxe/rxe_mr.c                 |   8 +-
 drivers/infiniband/sw/rxe/rxe_net.c                |   2 +-
 drivers/infiniband/sw/rxe/rxe_resp.c               |  17 +-
 drivers/infiniband/sw/siw/siw.h                    |   1 +
 drivers/infiniband/sw/siw/siw_mem.c                |   2 +-
 drivers/infiniband/ulp/rtrs/rtrs-clt.c             |  45 +-
 drivers/infiniband/ulp/srpt/ib_srpt.c              |  21 +-
 drivers/infiniband/ulp/srpt/ib_srpt.h              |   4 +-
 drivers/input/ff-core.c                            |   2 +-
 drivers/input/input.c                              |   2 +
 drivers/input/joystick/xpad.c                      |   1 +
 drivers/input/misc/da7280.c                        |   1 -
 drivers/input/mouse/cyapa.c                        |   4 +-
 drivers/input/mouse/trackpoint.c                   |   2 +
 drivers/input/mouse/trackpoint.h                   |   1 +
 drivers/input/touchscreen/goodix_fwupload.c        |   4 +-
 drivers/interconnect/qcom/icc-rpm.c                |   7 +-
 drivers/interconnect/qcom/smd-rpm.c                |   8 +-
 drivers/interconnect/qcom/smd-rpm.h                |   2 +-
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c        |  16 +-
 drivers/irqchip/irq-gic-common.c                   |   2 +-
 drivers/irqchip/irq-gic-v3.c                       |   4 +-
 drivers/irqchip/irq-gic-v4.c                       |  39 +-
 drivers/irqchip/irq-gic.c                          |   4 +-
 drivers/irqchip/irq-mst-intc.c                     |   3 +
 drivers/irqchip/irq-sifive-plic.c                  |   2 +-
 drivers/mailbox/arm_mhu_db.c                       |   1 -
 drivers/mailbox/qcom-ipcc.c                        |   5 +-
 drivers/md/dm-cache-metadata.c                     |   4 +-
 drivers/md/dm-cache-target.c                       |  15 +-
 drivers/md/dm-crypt.c                              |  17 +-
 drivers/md/dm-integrity.c                          |  30 +-
 drivers/md/dm-ioctl.c                              |   2 +-
 drivers/md/dm-log-userspace-base.c                 |   6 +-
 drivers/md/dm-mpath.c                              |   6 +-
 drivers/md/dm-raid.c                               |   3 +-
 drivers/md/dm-snap.c                               |  14 +-
 drivers/md/dm-sysfs.c                              |  17 +-
 drivers/md/dm-table.c                              | 145 +++---
 drivers/md/dm-thin-metadata.c                      |   5 +-
 drivers/md/dm-thin.c                               |   6 +-
 drivers/md/dm-verity-target.c                      |  27 +-
 drivers/md/dm-zone.c                               |   2 +
 drivers/md/dm-zoned-reclaim.c                      |  18 +-
 drivers/md/dm.c                                    |   4 +-
 drivers/md/dm.h                                    |  18 +-
 drivers/md/persistent-data/dm-btree-remove.c       |  13 +-
 drivers/md/persistent-data/dm-btree.c              |   8 +-
 drivers/md/persistent-data/dm-space-map-common.c   |   9 +-
 drivers/md/raid5.c                                 |   7 +
 drivers/media/platform/atmel/atmel-isc-base.c      |  15 +-
 drivers/media/platform/marvell/mcam-core.c         |  14 +-
 drivers/memory/tegra/tegra210-emc-core.c           |  16 +-
 drivers/misc/bcm-vk/bcm_vk_sg.c                    |  43 +-
 drivers/misc/ibmvmc.c                              |  16 +-
 drivers/misc/vmw_vmci/vmci_context.c               |   2 +-
 drivers/misc/vmw_vmci/vmci_event.c                 |   7 +-
 drivers/mmc/host/jz4740_mmc.c                      |   5 +-
 drivers/mmc/host/meson-gx-mmc.c                    |  26 +-
 drivers/mmc/host/mmci.c                            |   4 +-
 drivers/mmc/host/omap.c                            |   4 +-
 drivers/mmc/host/sdhci-esdhc-imx.c                 |  17 +
 drivers/mmc/host/sunxi-mmc.c                       |  18 +-
 drivers/mtd/mtdcore.c                              |   1 +
 drivers/mtd/spi-nor/spansion.c                     |   4 -
 drivers/net/amt.c                                  |  61 +--
 drivers/net/bonding/bond_main.c                    |  24 +-
 drivers/net/can/dev/skb.c                          |   6 +-
 drivers/net/dsa/b53/b53_common.c                   | 112 +++-
 drivers/net/dsa/b53/b53_priv.h                     |   1 +
 drivers/net/dsa/b53/b53_regs.h                     |  18 +
 drivers/net/dsa/b53/b53_srab.c                     |   2 +-
 drivers/net/dsa/bcm_sf2.c                          |   5 +
 drivers/net/dsa/microchip/ksz_common.c             |   1 +
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |  13 +-
 drivers/net/ethernet/broadcom/bcm4908_enet.c       | 195 +++++--
 drivers/net/ethernet/broadcom/bcmsysport.c         |  20 +-
 drivers/net/ethernet/broadcom/bgmac-platform.c     |   3 +-
 drivers/net/ethernet/broadcom/bgmac.c              |   8 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  59 +--
 drivers/net/ethernet/broadcom/genet/bcmgenet.c     |  21 +-
 drivers/net/ethernet/broadcom/tg3.c                |  43 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c |   4 +-
 drivers/net/ethernet/freescale/gianfar.c           |   1 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      |   3 +-
 drivers/net/ethernet/intel/iavf/iavf_adminq.c      |   1 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c      |  42 +-
 .../net/ethernet/marvell/octeontx2/nic/otx2_pf.c   |   2 +-
 .../net/ethernet/marvell/prestera/prestera_main.c  |  28 +-
 drivers/net/ethernet/mediatek/mtk_ppe.c            |   5 +-
 .../net/ethernet/mellanox/mlx5/core/en/params.c    |   8 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en_common.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c  |   3 +-
 .../net/ethernet/mellanox/mlx5/core/ipoib/ipoib.h  |   2 +-
 .../ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c |  26 +-
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c  |   3 +-
 drivers/net/ethernet/microchip/encx24j600.c        |   3 +-
 drivers/net/ethernet/microchip/sparx5/sparx5_ptp.c |  10 +-
 drivers/net/ethernet/microsoft/mana/mana_en.c      |   7 +-
 drivers/net/ethernet/qualcomm/qca_spi.c            |   4 +-
 drivers/net/ethernet/realtek/8139cp.c              |   8 +-
 drivers/net/ethernet/sfc/ptp.c                     | 108 ++--
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c     |  10 +-
 drivers/net/ethernet/stmicro/stmmac/norm_desc.c    |   2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   1 +
 .../net/ethernet/stmicro/stmmac/stmmac_ethtool.c   |  11 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 110 ++--
 drivers/net/gtp.c                                  |  66 ++-
 drivers/net/hyperv/rndis_filter.c                  |   6 +-
 drivers/net/ipvlan/ipvlan_core.c                   |   6 +-
 drivers/net/ipvlan/ipvlan_l3s.c                    |   6 +-
 drivers/net/macsec.c                               |  15 +-
 drivers/net/phy/at803x.c                           |  54 ++
 drivers/net/phy/marvell.c                          |  97 +++-
 drivers/net/phy/phylink.c                          | 100 +++-
 drivers/net/phy/sfp-bus.c                          |  20 +
 drivers/net/phy/sfp.c                              |   5 +
 drivers/net/phy/sfp.h                              |   1 +
 drivers/net/team/team.c                            |  12 +-
 drivers/net/tun.c                                  |  21 +-
 drivers/net/usb/cdc_ncm.c                          |   4 +-
 drivers/net/veth.c                                 |   4 +
 drivers/net/virtio_net.c                           |  12 +-
 drivers/net/wireless/ath/ath11k/ahb.c              |   5 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c            |  16 +-
 drivers/net/wireless/ath/ath11k/dp_tx.h            |   2 +-
 drivers/net/wireless/ath/ath11k/hal_tx.h           |   4 +-
 drivers/net/wireless/ath/ath11k/mac.c              |   7 +-
 drivers/net/wireless/ath/ath9k/htc_drv_main.c      |   8 +-
 drivers/net/wireless/mac80211_hwsim.c              |   2 +-
 drivers/net/wireless/mediatek/mt76/mt76.h          |   3 +-
 .../net/wireless/mediatek/mt76/mt7915/coredump.c   |   7 +-
 drivers/net/wireless/mediatek/mt76/mt7915/init.c   |   4 +-
 drivers/net/wireless/mediatek/mt76/mt7915/main.c   |   2 +-
 .../net/wireless/mediatek/mt76/mt7921/pci_mac.c    |   4 +-
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h   |   2 +-
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu_core.c  | 140 ++---
 drivers/nvme/common/auth.c                         |   6 +-
 drivers/nvme/host/core.c                           |  12 +
 drivers/nvme/host/fc.c                             |   4 +-
 drivers/nvme/host/multipath.c                      |   7 +
 drivers/nvme/host/tcp.c                            |  19 +-
 drivers/nvme/target/fc.c                           |  19 +-
 drivers/nvme/target/io-cmd-file.c                  |  47 +-
 drivers/nvme/target/loop.c                         |   1 +
 drivers/nvme/target/rdma.c                         |  57 ++-
 drivers/nvme/target/tcp.c                          |  50 +-
 drivers/nvme/target/zns.c                          |   3 +-
 drivers/phy/ingenic/phy-ingenic-usb.c              |   1 -
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c     |   9 +-
 drivers/phy/ti/phy-ti-pipe3.c                      |  63 ++-
 drivers/pinctrl/stm32/pinctrl-stm32.c              |  12 +-
 drivers/platform/x86/amd/pmc.c                     |   4 +
 drivers/ptp/ptp_clock.c                            |   5 +
 drivers/ptp/ptp_kvm_x86.c                          |   7 +-
 drivers/ptp/ptp_private.h                          |  12 +-
 drivers/ptp/ptp_sysfs.c                            |  18 +-
 drivers/ptp/ptp_vclock.c                           | 128 +++--
 drivers/regulator/Kconfig                          |   1 +
 drivers/regulator/qcom_spmi-regulator.c            |  35 +-
 drivers/remoteproc/imx_rproc.c                     |  18 +-
 drivers/reset/reset-scmi.c                         |   1 +
 drivers/rtc/rtc-ftrtc010.c                         |  69 +--
 drivers/s390/block/dasd.c                          |   1 +
 drivers/s390/block/dasd_eckd.c                     |  55 +-
 drivers/s390/block/dasd_int.h                      |  15 +
 drivers/s390/block/dasd_ioctl.c                    |   4 +-
 drivers/s390/block/dcssblk.c                       |   3 +-
 drivers/scsi/aha1542.c                             |   2 -
 drivers/scsi/aic7xxx/aic7xxx_core.c                |   2 +-
 drivers/scsi/device_handler/scsi_dh_rdac.c         |   6 +-
 drivers/scsi/mpi3mr/mpi3mr.h                       |   1 +
 drivers/scsi/mpi3mr/mpi3mr_fw.c                    |  18 +
 drivers/scsi/scsi_debug.c                          |  74 ++-
 drivers/scsi/sd_zbc.c                              |   9 +-
 drivers/soundwire/qcom.c                           |   2 +
 drivers/spi/spi-bcm63xx-hsspi.c                    |   1 +
 drivers/spi/spi-cadence-quadspi.c                  |   4 +-
 drivers/spi/spi-fsl-spi.c                          |   8 +
 drivers/spi/spi-omap2-mcspi.c                      | 240 ++++++---
 drivers/spi/spi-pic32-sqi.c                        |   3 +-
 drivers/spi/spi-tegra210-quad.c                    |  31 +-
 drivers/spi/spi.c                                  |  44 +-
 .../staging/media/atomisp/pci/sh_css_param_dvs.c   |  11 +-
 .../media/atomisp/pci/sh_css_param_shading.c       |   4 +-
 drivers/staging/media/atomisp/pci/sh_css_params.c  |  35 +-
 drivers/staging/rtl8723bs/core/rtw_mlme.c          |  14 +-
 drivers/target/iscsi/iscsi_target.c                |  22 +-
 drivers/target/iscsi/iscsi_target_nego.c           |   6 +-
 drivers/target/target_core_alua.c                  |   7 +
 drivers/target/target_core_configfs.c              |  16 +-
 drivers/target/target_core_pr.c                    |   9 +-
 drivers/tty/serial/8250/8250_lpss.c                |   3 +
 drivers/tty/serial/rda-uart.c                      |  36 +-
 drivers/tty/serial/samsung_tty.c                   |   8 +-
 drivers/tty/serial/sc16is7xx.c                     |   2 +-
 drivers/tty/serial/serial_txx9.c                   |  56 +-
 drivers/tty/serial/sh-sci.c                        |  10 +-
 drivers/tty/tty_io.c                               |   3 +-
 drivers/tty/vt/keyboard.c                          |   6 +
 drivers/tty/vt/vt.c                                |   2 +
 drivers/ufs/core/ufs_bsg.c                         |   7 +-
 drivers/ufs/host/ufs-mediatek.c                    |  12 +-
 drivers/usb/cdns3/cdns3-gadget.c                   |   6 +-
 drivers/usb/dwc3/core.h                            |   7 +-
 drivers/usb/dwc3/dwc3-xilinx.c                     | 146 +++---
 drivers/usb/dwc3/ep0.c                             |   4 +-
 drivers/usb/dwc3/gadget.c                          | 283 ++++++----
 drivers/usb/gadget/function/f_mass_storage.c       |   8 +-
 drivers/usb/gadget/function/f_midi.c               |   4 +
 drivers/usb/gadget/function/f_ncm.c                |   7 +-
 drivers/usb/gadget/function/f_uac1_legacy.c        |   8 +-
 drivers/usb/gadget/function/storage_common.c       |   7 +-
 drivers/usb/gadget/function/storage_common.h       |   3 +-
 drivers/usb/gadget/function/u_serial.c             | 170 ++++--
 drivers/usb/gadget/function/u_uac1_legacy.c        |  17 +-
 drivers/usb/host/pci-quirks.c                      |  13 +-
 drivers/usb/misc/usbtest.c                         |   3 +
 drivers/usb/serial/garmin_gps.c                    |  31 +-
 drivers/usb/serial/io_edgeport.c                   | 141 +++--
 drivers/usb/serial/oti6858.c                       |  16 +-
 drivers/usb/serial/sierra.c                        |  18 +-
 drivers/usb/serial/upd78f0730.c                    |  13 +-
 drivers/usb/storage/uas-detect.h                   |   8 +-
 drivers/usb/typec/ucsi/ucsi.c                      |  10 +-
 drivers/usb/typec/ucsi/ucsi.h                      |   1 +
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  33 ++
 drivers/vdpa/vdpa.c                                |   7 +-
 drivers/vfio/fsl-mc/vfio_fsl_mc.c                  |  10 +-
 drivers/vfio/platform/vfio_platform_common.c       |  10 +-
 drivers/vhost/net.c                                |   2 +-
 drivers/vhost/scsi.c                               |  27 +-
 drivers/vhost/test.c                               |   4 +
 drivers/vhost/vhost.c                              |   3 +-
 drivers/video/console/vgacon.c                     |   2 +
 drivers/video/fbdev/aty/radeon_base.c              |   3 +
 drivers/video/fbdev/fm2fb.c                        |   2 +-
 drivers/video/fbdev/macmodes.c                     |   2 +-
 drivers/video/fbdev/smscufx.c                      |  26 +-
 drivers/video/fbdev/sstfb.c                        |   3 +
 drivers/video/fbdev/valkyriefb.c                   |   3 +-
 drivers/video/fbdev/vfb.c                          |  18 +-
 drivers/w1/masters/ds2482.c                        |  36 +-
 drivers/w1/slaves/w1_ds2805.c                      |   8 +-
 drivers/w1/slaves/w1_ds28e04.c                     |  18 +-
 drivers/w1/slaves/w1_therm.c                       |  45 +-
 drivers/w1/w1.c                                    |  21 +-
 drivers/w1/w1_int.c                                |   8 +-
 drivers/w1/w1_netlink.c                            |   8 +-
 drivers/watchdog/npcm_wdt.c                        |  35 +-
 drivers/xen/gntdev.c                               |   8 +-
 drivers/xen/grant-table.c                          |  37 +-
 drivers/xen/pvcalls-back.c                         |  26 +-
 fs/9p/v9fs_vfs.h                                   |   7 +-
 fs/9p/vfs_dir.c                                    |  10 +-
 fs/9p/vfs_inode.c                                  |  26 +-
 fs/9p/vfs_inode_dotl.c                             |   6 +-
 fs/9p/vfs_super.c                                  |  29 +-
 fs/adfs/dir_fplus.c                                |   2 +
 fs/afs/rxrpc.c                                     |   8 +-
 fs/aio.c                                           |   7 +-
 fs/btrfs/block-group.c                             |   6 +-
 fs/btrfs/delayed-inode.c                           |  71 +--
 fs/btrfs/free-space-cache.c                        |  10 +
 fs/btrfs/inode.c                                   |  12 +-
 fs/btrfs/ioctl.c                                   |   2 +-
 fs/btrfs/scrub.c                                   |   8 +-
 fs/btrfs/send.c                                    |  27 +-
 fs/btrfs/struct-funcs.c                            |   2 +-
 fs/btrfs/super.c                                   |   5 +-
 fs/btrfs/verity.c                                  |   2 +-
 fs/btrfs/volumes.c                                 |  38 ++
 fs/btrfs/xattr.c                                   |   9 +
 fs/btrfs/zoned.c                                   |   5 +
 fs/ceph/addr.c                                     |  12 +
 fs/coredump.c                                      |   4 +
 fs/crypto/keysetup.c                               |  14 +-
 fs/dcache.c                                        |  16 +-
 fs/direct-io.c                                     |  15 +-
 fs/dlm/config.c                                    |   9 +-
 fs/dlm/member.c                                    |  17 +-
 fs/eventpoll.c                                     |  11 +-
 fs/ext4/extents.c                                  |   8 +-
 fs/ext4/inline.c                                   |   6 +
 fs/ext4/xattr.c                                    |  12 +
 fs/f2fs/file.c                                     |  14 +-
 fs/fuse/file.c                                     |   2 +-
 fs/fuse/readdir.c                                  |   2 +
 fs/fuse/xattr.c                                    |   2 +-
 fs/inode.c                                         |   3 +-
 fs/jbd2/journal.c                                  |   3 +
 fs/kernfs/dir.c                                    |  52 +-
 fs/kernfs/symlink.c                                |  17 +-
 fs/nfs/dir.c                                       | 159 +++---
 fs/nfs/flexfilelayout/flexfilelayout.c             |  92 +++-
 fs/nfs/flexfilelayout/flexfilelayout.h             |   1 +
 fs/nfs/internal.h                                  |  30 ++
 fs/nfs/nfs4client.c                                |   7 +-
 fs/nfs/nfs4proc.c                                  |   5 +-
 fs/nfs/pnfs.c                                      |  14 +-
 fs/ntfs3/frecord.c                                 |   9 +-
 fs/ntfs3/index.c                                   |  10 +
 fs/ntfs3/xattr.c                                   |   6 +-
 fs/ocfs2/cluster/heartbeat.c                       |  16 +-
 fs/ocfs2/dlmfs/userdlm.c                           |  12 +-
 fs/ocfs2/dlmglue.c                                 |  19 +-
 fs/ocfs2/inode.c                                   |  17 +-
 fs/ocfs2/journal.c                                 |  30 +-
 fs/ocfs2/journal.h                                 |  17 +-
 fs/ocfs2/ocfs2.h                                   |   1 +
 fs/ocfs2/super.c                                   |   1 +
 fs/overlayfs/dir.c                                 |  17 +-
 fs/overlayfs/namei.c                               |  11 +-
 fs/overlayfs/ovl_entry.h                           |   2 +
 fs/overlayfs/super.c                               |  22 +
 fs/proc/base.c                                     |  10 +-
 fs/proc/proc_sysctl.c                              |   5 +-
 fs/smb/client/cifsacl.h                            |  14 -
 fs/smb/client/cifsproto.h                          |   1 +
 fs/smb/client/cifssmb.c                            |  29 +-
 fs/smb/client/connect.c                            |   6 +-
 fs/smb/client/file.c                               |  44 +-
 fs/smb/client/netmisc.c                            |   3 +-
 fs/smb/client/readdir.c                            |   3 +-
 fs/smb/client/sess.c                               |   4 +-
 fs/smb/client/smb2misc.c                           |  16 +
 fs/smb/client/smb2ops.c                            |   6 +-
 fs/smb/client/smb2pdu.c                            |  29 +-
 fs/smb/server/smb2pdu.c                            | 436 ++++++++++------
 fs/smb/server/smb_common.c                         |  34 +-
 fs/smb/server/smb_common.h                         |   5 +
 fs/smb/server/smbacl.c                             |  37 +-
 fs/smb/server/transport_tcp.c                      |   7 +-
 fs/smb/server/vfs.c                                |   4 +
 fs/smb/server/vfs_cache.h                          |   2 +
 fs/splice.c                                        |   6 +
 fs/stat.c                                          |   3 +
 fs/udf/super.c                                     |  99 +++-
 fs/userfaultfd.c                                   |  22 +-
 fs/xattr.c                                         |   2 +-
 fs/xfs/xfs_aops.c                                  |   2 +-
 fs/xfs/xfs_bmap_util.c                             |  11 +-
 fs/xfs/xfs_file.c                                  |   2 +-
 fs/xfs/xfs_iomap.c                                 |  20 +-
 fs/xfs/xfs_iomap.h                                 |   3 +-
 fs/xfs/xfs_pnfs.c                                  |   9 +-
 fs/zonefs/file.c                                   |   9 +-
 include/acpi/acpi_bus.h                            |   1 +
 include/linux/arm-smccc.h                          |   7 +
 include/linux/bpf.h                                |   8 +-
 include/linux/can/dev.h                            |   2 +-
 include/linux/can/skb.h                            |   4 +-
 include/linux/cpufreq.h                            |   3 +
 include/linux/dim.h                                |   7 +
 include/linux/filter.h                             |   9 +
 include/linux/if_vlan.h                            |   9 +-
 include/linux/key.h                                |   3 +
 include/linux/llist.h                              |  42 ++
 include/linux/mmzone.h                             |   7 +-
 include/linux/netdevice.h                          |   7 +-
 include/linux/nsc_gpio.h                           |   2 +-
 include/linux/page_counter.h                       |   4 +
 include/linux/phylink.h                            | 104 +++-
 include/linux/sched.h                              |   2 +-
 include/linux/sched/task.h                         |   5 +-
 include/linux/sfp.h                                |   6 +
 include/linux/skbuff.h                             |  19 +-
 include/linux/sunrpc/xdr.h                         |   1 +
 include/linux/tcp.h                                |   6 +-
 include/net/9p/client.h                            |   2 +-
 include/net/af_rxrpc.h                             |   3 +-
 include/net/bluetooth/hci_core.h                   |  14 +-
 include/net/bluetooth/l2cap.h                      |   6 +-
 include/net/codel.h                                |   5 +
 include/net/codel_impl.h                           |  16 +-
 include/net/dropreason.h                           |   6 +
 include/net/dst.h                                  |   3 +-
 include/net/dst_metadata.h                         |   2 +
 include/net/gro.h                                  |   8 +-
 include/net/inet_connection_sock.h                 |   1 +
 include/net/inet_hashtables.h                      |   2 +
 include/net/ip_vs.h                                |   2 +-
 include/net/netdev_queues.h                        |  39 +-
 include/net/netfilter/nf_conntrack_helper.h        |   1 +
 include/net/netfilter/nf_queue.h                   |   1 +
 include/net/netns/netfilter.h                      |   1 +
 include/net/request_sock.h                         |   7 +-
 include/net/route.h                                |   7 +-
 include/net/seg6.h                                 |   7 +
 include/net/seg6_hmac.h                            |  10 +-
 include/net/sock.h                                 |  24 +-
 include/net/tcp.h                                  |   9 +
 include/net/xsk_buff_pool.h                        |   3 +
 include/scsi/scsi_proto.h                          |   3 +
 include/sound/hda_codec.h                          |   6 +-
 include/trace/events/huge_memory.h                 |   6 +-
 include/trace/events/iocost.h                      |   7 +-
 include/trace/events/oom.h                         |   8 +-
 include/uapi/linux/io_uring.h                      |   2 +
 io_uring/io_uring.c                                |  23 +-
 io_uring/rsrc.c                                    |  26 +-
 io_uring/rw.c                                      |   1 +
 kernel/bpf/arraymap.c                              |   2 +-
 kernel/bpf/bpf_iter.c                              |  17 +-
 kernel/bpf/bpf_lsm.c                               |   4 -
 kernel/bpf/btf.c                                   |  26 +-
 kernel/bpf/core.c                                  |  52 +-
 kernel/bpf/cpumap.c                                |  22 +-
 kernel/bpf/devmap.c                                |   1 +
 kernel/bpf/preload/iterators/iterators.lskel.h     |   6 +-
 kernel/bpf/syscall.c                               |  49 +-
 kernel/bpf/task_iter.c                             |   6 +-
 kernel/bpf/trampoline.c                            |  19 +-
 kernel/bpf/verifier.c                              |  38 +-
 kernel/dma/coherent.c                              |  11 +-
 kernel/dma/swiotlb.c                               |   9 +-
 kernel/events/core.c                               |   7 +-
 kernel/fork.c                                      |   3 +
 kernel/kprobes.c                                   | 328 ++++++------
 kernel/locking/osq_lock.c                          |  81 ++-
 kernel/ptrace.c                                    |   6 +
 kernel/rcu/tree_nocb.h                             |   6 +-
 kernel/sched/core.c                                |  18 +-
 kernel/sched/core_sched.c                          |   3 +-
 kernel/sched/pelt.c                                |   2 +-
 kernel/sched/sched.h                               |  19 +
 kernel/time/timekeeping.c                          |   8 +-
 kernel/trace/bpf_trace.c                           |  24 +-
 kernel/trace/trace_eprobe.c                        |  96 ++--
 kernel/trace/trace_events_filter.c                 |   5 +
 kernel/trace/trace_events_hist.c                   |   5 +
 kernel/trace/trace_kprobe.c                        |  11 +-
 kernel/trace/trace_probe.c                         |  16 +-
 kernel/trace/trace_probe_tmpl.h                    |  14 +-
 kernel/trace/trace_recursion_record.c              |  17 +-
 kernel/trace/trace_uprobe.c                        |  79 ++-
 kernel/tsacct.c                                    |  10 +-
 lib/bitmap.c                                       |  24 +-
 lib/bootconfig.c                                   |   7 +-
 lib/dim/net_dim.c                                  |   6 -
 lib/errseq.c                                       |  42 +-
 lib/maple_tree.c                                   |  45 +-
 lib/seq_buf.c                                      |   2 +-
 lib/test_bpf.c                                     |   1 -
 lib/test_sysctl.c                                  |   2 +-
 lib/test_xarray.c                                  |  70 +++
 lib/xarray.c                                       |   8 +-
 mm/damon/core.c                                    |   5 +-
 mm/filemap.c                                       |   7 +
 mm/gup.c                                           |  12 +-
 mm/hugetlb.c                                       |  21 +-
 mm/internal.h                                      |  30 +-
 mm/khugepaged.c                                    |  58 ++-
 mm/ksm.c                                           |  39 +-
 mm/memcontrol.c                                    | 160 +-----
 mm/memory_hotplug.c                                |  44 +-
 mm/mempolicy.c                                     |   6 +-
 mm/mmzone.c                                        |   2 +-
 mm/mremap.c                                        |   7 +
 mm/page_alloc.c                                    | 118 +++--
 mm/page_counter.c                                  | 182 +++++++
 mm/vmscan.c                                        |   4 +-
 net/9p/protocol.c                                  |  12 +-
 net/batman-adv/bat_iv_ogm.c                        |   2 +-
 net/bluetooth/hci_conn.c                           |  23 +-
 net/bluetooth/hci_core.c                           |  48 +-
 net/bluetooth/hci_event.c                          |  42 +-
 net/bluetooth/hci_sync.c                           |  69 ++-
 net/bluetooth/hci_sysfs.c                          |  17 +-
 net/bluetooth/l2cap_core.c                         | 259 +++++-----
 net/bluetooth/l2cap_sock.c                         |  18 +-
 net/bluetooth/mgmt.c                               | 331 +++++++++---
 net/bluetooth/mgmt_config.c                        |  10 +-
 net/bluetooth/mgmt_util.c                          |  23 +-
 net/bluetooth/msft.c                               | 107 ++--
 net/bluetooth/smp.c                                |  26 +-
 net/bridge/br_arp_nd_proxy.c                       |   6 +-
 net/bridge/br_if.c                                 |   6 +-
 net/bridge/br_input.c                              |  18 +-
 net/bridge/br_netlink.c                            |   2 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |   2 +-
 net/core/dev.c                                     |  44 +-
 net/core/filter.c                                  | 136 +++--
 net/core/gro.c                                     |  12 +-
 net/core/lwt_bpf.c                                 |  60 ++-
 net/core/skbuff.c                                  |   2 +-
 net/core/skmsg.c                                   |   4 +-
 net/core/sock.c                                    |   5 +-
 net/core/sock_reuseport.c                          |  33 +-
 net/devlink/leftover.c                             |   5 +
 net/ieee802154/socket.c                            |   4 +
 net/ipv4/af_inet.c                                 |   5 +-
 net/ipv4/fib_trie.c                                |  14 +-
 net/ipv4/fou_core.c                                |  31 +-
 net/ipv4/igmp.c                                    |   2 +
 net/ipv4/inet_connection_sock.c                    |  38 +-
 net/ipv4/inet_fragment.c                           |  61 ++-
 net/ipv4/inet_hashtables.c                         |  11 +
 net/ipv4/inet_timewait_sock.c                      |   6 +-
 net/ipv4/ip_fragment.c                             |  17 +-
 net/ipv4/ip_input.c                                |   8 +-
 net/ipv4/ip_output.c                               |  23 +-
 net/ipv4/ip_tunnel.c                               |   6 +-
 net/ipv4/netfilter/arp_tables.c                    |   5 +-
 net/ipv4/netfilter/ip_tables.c                     |   5 +-
 net/ipv4/route.c                                   |  31 +-
 net/ipv4/syncookies.c                              |  12 +-
 net/ipv4/tcp.c                                     |  16 +-
 net/ipv4/tcp_input.c                               |  16 +-
 net/ipv4/tcp_ipv4.c                                |  23 +-
 net/ipv4/tcp_metrics.c                             |   3 +-
 net/ipv4/tcp_minisocks.c                           |   2 +-
 net/ipv4/udp.c                                     |   5 +-
 net/ipv4/udp_offload.c                             |   9 +-
 net/ipv4/xfrm4_input.c                             |   2 +-
 net/ipv4/xfrm4_protocol.c                          |   2 +-
 net/ipv6/af_inet6.c                                |   8 +-
 net/ipv6/calipso.c                                 |  17 +-
 net/ipv6/exthdrs.c                                 |   7 +-
 net/ipv6/exthdrs_core.c                            |   7 +-
 net/ipv6/icmp.c                                    |  10 +-
 net/ipv6/ip6_fib.c                                 |  16 +-
 net/ipv6/ip6_input.c                               |   4 +
 net/ipv6/ip6_output.c                              |  13 +-
 net/ipv6/ip6mr.c                                   |  45 +-
 net/ipv6/ipv6_sockglue.c                           | 108 ----
 net/ipv6/mip6.c                                    |   9 +-
 net/ipv6/netfilter/ip6_tables.c                    |   5 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |  14 +-
 net/ipv6/reassembly.c                              |  14 +-
 net/ipv6/route.c                                   |  66 +--
 net/ipv6/seg6.c                                    |  35 +-
 net/ipv6/seg6_hmac.c                               |   5 +-
 net/ipv6/seg6_iptunnel.c                           |  46 +-
 net/ipv6/seg6_local.c                              | 144 +++++-
 net/ipv6/sit.c                                     |   2 +-
 net/ipv6/tcp_ipv6.c                                |   2 +-
 net/ipv6/udp.c                                     |   5 +-
 net/iucv/af_iucv.c                                 |   9 +
 net/mac80211/cfg.c                                 |  53 +-
 net/mac80211/ibss.c                                |  23 +-
 net/mac80211/ieee80211_i.h                         |   3 +
 net/mac80211/link.c                                |   8 +-
 net/mac80211/ocb.c                                 |  23 +-
 net/mac80211/tx.c                                  |  44 +-
 net/mac802154/llsec.c                              |   2 +
 net/mctp/af_mctp.c                                 |   2 +-
 net/mptcp/options.c                                |  12 +-
 net/mptcp/protocol.c                               |   3 +-
 net/mptcp/subflow.c                                |   7 +
 net/netfilter/core.c                               |  17 +-
 net/netfilter/ipvs/ip_vs_app.c                     |   2 +-
 net/netfilter/ipvs/ip_vs_conn.c                    |   4 +-
 net/netfilter/ipvs/ip_vs_core.c                    |  12 +-
 net/netfilter/ipvs/ip_vs_ctl.c                     |  30 +-
 net/netfilter/ipvs/ip_vs_ftp.c                     |  20 +-
 net/netfilter/ipvs/ip_vs_lblc.c                    |   8 +-
 net/netfilter/ipvs/ip_vs_lblcr.c                   |  13 +-
 net/netfilter/ipvs/ip_vs_sync.c                    |  42 +-
 net/netfilter/nf_conntrack_helper.c                |  20 +-
 net/netfilter/nf_conntrack_sip.c                   |   4 +-
 net/netfilter/nf_flow_table_ip.c                   |   2 +
 net/netfilter/nf_nat_masquerade.c                  |   4 +-
 net/netfilter/nf_queue.c                           |  13 +-
 net/netfilter/nf_tables_api.c                      |  21 +-
 net/netfilter/nf_tables_offload.c                  |   3 +
 net/netfilter/nfnetlink_hook.c                     |  19 +-
 net/netfilter/nft_ct.c                             | 119 ++++-
 net/netfilter/xt_NETMAP.c                          |   4 +-
 net/netfilter/xt_recent.c                          |   7 +-
 net/openvswitch/flow.c                             |  19 +-
 net/qrtr/ns.c                                      |  34 +-
 net/rds/ib_sysctl.c                                |   2 +-
 net/rds/rdma.c                                     |   5 +-
 net/rds/sysctl.c                                   |   2 +-
 net/rds/tcp.c                                      |   2 +-
 net/rxrpc/input.c                                  |  20 +-
 net/rxrpc/sendmsg.c                                |  79 +--
 net/sched/act_ife.c                                |  13 +-
 net/sched/sch_teql.c                               |   9 +-
 net/sctp/sm_make_chunk.c                           |  43 +-
 net/sctp/sm_statefuns.c                            |  16 +-
 net/sctp/socket.c                                  |  14 +-
 net/sctp/stream.c                                  |   2 +
 net/sctp/stream_interleave.c                       |  38 +-
 net/socket.c                                       |  11 +-
 net/sunrpc/auth_gss/svcauth_gss.c                  |  62 ++-
 net/sunrpc/clnt.c                                  |   5 +-
 net/sunrpc/rpc_pipe.c                              |   1 +
 net/sunrpc/xdr.c                                   |   7 +
 net/sunrpc/xprtrdma/frwr_ops.c                     |  89 ++--
 net/sunrpc/xprtrdma/transport.c                    |   2 +
 net/sunrpc/xprtrdma/verbs.c                        |  16 +-
 net/sunrpc/xprtrdma/xprt_rdma.h                    |  10 +-
 net/tipc/bearer.c                                  |  33 ++
 net/tls/tls_device.c                               |  34 +-
 net/tls/tls_sw.c                                   |  25 +-
 net/unix/garbage.c                                 |   3 -
 net/vmw_vsock/af_vsock.c                           |   3 +-
 net/vmw_vsock/virtio_transport.c                   |  16 +-
 net/wireless/nl80211.c                             |   9 +-
 net/wireless/scan.c                                |   3 +-
 net/xdp/xsk.c                                      |   5 +
 net/xdp/xsk_buff_pool.c                            |  39 +-
 net/xfrm/xfrm_interface_core.c                     |   8 +
 net/xfrm/xfrm_replay.c                             |   6 +-
 security/apparmor/include/match.h                  |  11 +-
 security/apparmor/include/policy.h                 |  20 +
 security/apparmor/lsm.c                            |  19 +
 security/apparmor/match.c                          |  54 +-
 security/apparmor/net.c                            |   1 +
 security/apparmor/policy.c                         |   3 +
 security/apparmor/policy_unpack.c                  |   4 +-
 security/keys/big_key.c                            |  16 +-
 security/keys/key.c                                |  14 +-
 security/keys/keyctl.c                             |   2 -
 security/keys/keyctl_pkey.c                        | 124 +++--
 security/keys/keyring.c                            |  25 +-
 security/keys/request_key.c                        |  14 +-
 security/keys/trusted-keys/trusted_core.c          |  15 +-
 sound/core/control_led.c                           |  62 ++-
 sound/core/jack.c                                  |   6 +
 sound/core/oss/pcm_oss.c                           |   4 +-
 sound/core/pcm.c                                   |  94 ++--
 sound/core/pcm_compat.c                            |  29 +-
 sound/core/pcm_memory.c                            |  30 +-
 sound/core/pcm_native.c                            | 228 ++++-----
 sound/core/rawmidi.c                               |   3 +
 sound/core/sound_oss.c                             |  35 +-
 sound/drivers/aloop.c                              |  12 +-
 sound/firewire/fcp.c                               |   5 +-
 sound/firewire/fireworks/fireworks_transaction.c   |   4 +-
 sound/hda/hdac_controller.c                        |  10 +-
 sound/pci/Kconfig                                  |   1 +
 sound/pci/hda/hda_codec.c                          |   1 -
 sound/pci/hda/hda_intel.c                          |  30 +-
 sound/pci/hda/hda_jack.c                           |  79 +--
 sound/pci/hda/hda_jack.h                           |   1 +
 sound/pci/hda/hda_sysfs.c                          |   5 +-
 sound/pci/hda/patch_realtek.c                      |  32 +-
 sound/soc/codecs/max98090.c                        |  22 +-
 sound/soc/codecs/rt1015.c                          |  81 ++-
 sound/soc/codecs/rt5645.c                          |   7 +-
 sound/soc/codecs/sta32x.c                          | 101 +++-
 sound/soc/codecs/wm8962.c                          |   2 +-
 sound/soc/codecs/wm_adsp.c                         |  10 +
 sound/soc/fsl/fsl_asrc.c                           |  22 +
 sound/soc/fsl/fsl_easrc.c                          |  10 +
 sound/soc/intel/avs/pcm.c                          |   2 +
 sound/soc/mediatek/mt8192/mt8192-dai-i2s.c         |  20 +-
 sound/soc/meson/axg-fifo.c                         |  30 +-
 sound/soc/qcom/qdsp6/q6asm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c          |  14 +-
 sound/soc/rockchip/rk3288_hdmi_analog.c            |  38 +-
 sound/soc/sof/control.c                            |  49 +-
 sound/soc/sof/intel/hda-codec.c                    |   4 +-
 sound/soc/sof/sof-priv.h                           |   4 +
 sound/usb/caiaq/device.c                           |  11 +-
 sound/usb/misc/ua101.c                             |  29 +-
 sound/usb/mixer.c                                  |  23 +
 sound/usb/mixer.h                                  |   2 +
 sound/usb/pcm.c                                    |   6 +
 tools/bootconfig/main.c                            |  29 +-
 tools/bootconfig/samples/exp-good-mixed-kv1.bconf  |   7 +
 tools/bootconfig/samples/good-mixed-kv1.bconf      |   5 +
 tools/bootconfig/scripts/bconf2ftrace.sh           |  21 +-
 tools/bootconfig/scripts/ftrace2bconf.sh           |   5 +-
 tools/bootconfig/test-bootconfig.sh                |  24 +
 tools/bpf/bpftool/common.c                         |  40 ++
 tools/bpf/bpftool/gen.c                            |  26 +-
 tools/bpf/bpftool/main.h                           |   1 +
 tools/bpf/bpftool/map.c                            |  93 ++--
 tools/cgroup/iocost_monitor.py                     |   7 +-
 tools/gpio/gpio-event-mon.c                        |   4 +-
 tools/gpio/gpio-hammer.c                           |   4 +-
 tools/gpio/lsgpio.c                                |   3 +-
 tools/include/nolibc/types.h                       |   6 +-
 tools/lib/bpf/btf.c                                |  14 +-
 tools/lib/bpf/libbpf.c                             |   3 +-
 tools/lib/bpf/skel_internal.h                      |  37 +-
 tools/perf/Makefile.perf                           |   2 +-
 tools/perf/tests/code-reading.c                    |  16 +-
 tools/perf/tests/pe-file-parsing.c                 |   2 +-
 tools/perf/util/evsel.c                            |   2 +-
 tools/perf/util/jitdump.c                          |   5 +-
 tools/perf/util/symbol.c                           |   9 +-
 tools/testing/cxl/test/cxl.c                       |   4 +-
 .../selftests/drivers/s390x/uvdevice/Makefile      |  19 +-
 .../ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc |   2 +-
 .../tcp_bidir_fast_retransmit_nosack.pkt           |  42 ++
 tools/testing/selftests/net/reuseport_bpf_numa.c   |   1 +
 tools/testing/selftests/proc/proc-pid-vm.c         |   2 -
 910 files changed, 13377 insertions(+), 6339 deletions(-)


