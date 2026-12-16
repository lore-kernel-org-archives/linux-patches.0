Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432849;
	b=xnBjGy+ClCL0B6pEW8se+uPoMirsg3IaMjRYVUqIma0D3atWk99b+tURXc+ip6MTJc7N
	 PmezHkurDSn4QnuNY59SmvdUBnmGqh8NPTnBfBpe6AqObryDlzDzR928hOz0PojGV/Flv
	 4QVV08gw0N63AqGj3XdA4l4EOpav6T7X+AWj6yj+lgLIfIaaIJIZuarlEUVRSIZhKOGPN
	 uox4WJcGgBlZWOgKFIdljPLstySkg7y9BfFScnuzxUBCZyD21TEIOZY4H020U9cncZTUQ
	 iTjiAuk2bon91EkcPLHQchOIT059utrwVXokXBGGXwJMMLZ7be7SrZde+jHd1+jG0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=tldWrqy+kJBt0fMVmadMOZvCb+6SbbiF9V1CzCsFqUQ=;
	b=dQrS5pdsRqEfzK4o1B/q8Fq+Sv3Y6YaECFZhsIhccyNhui0UQUJmzCG/NgCqrqYQsdLX
	 SMlDMcIyMMPG7ridglaeo5Vgi4/TvoL1gpLGGEZdEwewQgq4quu/sDBL2emDVvICKlWIN
	 tifOFfBT1+MPBQs2EzAdlGhr5GnQMQEd3KsL/U4jE1HJZYVYuEeDWcLDKPuvAO1spwmsb
	 UCtJPJ8TXNeolxti051A5WOI7Yk2skpwyh4eToYbFvW2hT3EsSjojNnHrxkSL+OfUYfg7
	 MkWjIBGE5ms/yv/619gZDzcBoSFVV8uXL9bu2RIxHn617HC/AhzXGK6lPMZSts2Vdug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9beUmCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33CA606A31D;
	Wed, 16 Dec 2026 14:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9beUmCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908D81F01562;
	Wed, 16 Dec 2026 14:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432849;
	bh=tldWrqy+kJBt0fMVmadMOZvCb+6SbbiF9V1CzCsFqUQ=;
	h=From:To:Cc:Subject:Date;
	b=I9beUmCMmhux/btNJNQEycGKZsyAG5e5fWCuNJniGPoljtXwT2bLhYdD5c6KG6sG+
	 10vFRMrL05ECOmTf70g5DrMB1CjogEHt1ty+yBDDgxlVTC660CkeVdzt9rSPQjBjHz
	 nqaDVTKdRRbMqnL8EfZW5W/egX3jnF18dJ05qQBk=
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
Subject: [PATCH 6.6 000/631] 6.6.166-rc1 review
Date: Wed, 16 Dec 2026 15:42:56 +0100
Message-ID: <20261216145253.832805489@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.6.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.6.166-rc1
X-KernelTest-Deadline: 2026-12-18T14:53+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.6.166 release.
There are 631 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.6.166-rc1

Eduard Zingerman <eddyz87@gmail.com>
    bpf: Simplify sanitize_err() signature

ZhangGuoDong <zhangguodong@kylinos.cn>
    smb: client: fix file name conversion on big-endian systems

Zhenwen Liang <zhenwenliang@google.com>
    smb: client: use clear_and_wake_up_bit() for the inode flag bits

Stefan Metzmacher <metze@samba.org>
    smb: client: use a counter for the nonce of encrypted messages

Elkin Cruz <elkin@google.com>
    smb: client: unlock reconnect_mutex before putting session on terminate

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    smb: client: fix shift of SID authority[0] in sid_to_key_str()

koraynilay <koray.fra@gmail.com>
    ksmbd: fix negative timestamps being saved to disk

koraynilay <koray.fra@gmail.com>
    ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: check FILE__MAP when rechecking remapped backing files

Petr Vaganov <petrvaganoff@gmail.com>
    selinux: fix uninit-value in selinux_socket_connect_helper()

Christian Göttsche <cgzones@googlemail.com>
    selinux: restore the context string on -ESTALE retry

Ziyang Guo <guoziyang25@nudt.edu.cn>
    selinux: recheck backing files on remap_file_pages()

Christian Göttsche <cgzones@googlemail.com>
    selinux: prevent stale AVC insertions after policy changes

Christian Göttsche <cgzones@googlemail.com>
    selinux: do not cache permissive grants after enabling enforcing mode

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: wake up blocked senders when no sf left

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: keep an orphan while it can send its data

Yuwei Chen <2522445001@qq.com>
    pmdomain: samsung: fix device node leak in exynos_pd_probe()

Yuho Choi <oss.patchbox@gmail.com>
    pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Guangshuo Li <lgs201920130244@gmail.com>
    pmdomain: imx: gpc: remove all initialized power domains

Dario Binacchi <dario.binacchi@amarulasolutions.com>
    pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Jay Hilton <jahilton@janestreet.com>
    perf/core: Use the elapsed period for frequency-mode period adjustment

Phat Dinh <phatdt1116@gmail.com>
    perf/core: Fix UAF from remove_on_exec with perf_event_open()

Usama Arif <usama.arif@linux.dev>
    perf/core: Fix perf_sample_data reuse across software events

Usama Arif <usama.arif@linux.dev>
    perf/core: Don't let BPF programs read an uninitialized sample address

Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
    misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Anandu Krishnan E <anandu.e@oss.qualcomm.com>
    misc: fastrpc: drop the DSP-response reference on channel removal

Xiang Mei <xmei5@asu.edu>
    wifi: nl80211: reject ADD_LINK for an already valid link ID

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    wifi: mac80211: handle failure to re-add interface on address change

Xiang Mei <xmei5@asu.edu>
    wifi: cfg80211: don't parse the SNAP header of a too-short A-MSDU subframe

Jaeyeong Lee <lee@jaeyeong.cc>
    wifi: cfg80211: initialize BSS nodes after failed rehash

Tristan Madani <tristan@talencesecurity.com>
    wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary

Vitor Soares <vitor.soares@toradex.com>
    wifi: brcmfmac: skip bus_reset cancel when the work was never initialized

James Buck <jbuck2005+linux@gmail.com>
    watchdog: sbsa_gwdt: restore WOR on resume

Ethan Nelson-Moore <enelsonmoore@gmail.com>
    watchdog: it87_wdt: remove documentation references to removed module parameters

Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
    watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Guenter Roeck <linux@roeck-us.net>
    watchdog: dw_wdt: Stop ping worker on system suspend

Lee Jones <lee@kernel.org>
    watchdog: da9063: Stop ping worker on system suspend

Liu Chao <liuc63@xiaopeng.com>
    watchdog: aspeed: bound the timeout before programming the reload value

Liu Chao <liuc63@xiaopeng.com>
    watchdog: aspeed: bound the pretimeout before scaling it

Li Wang <liwang@kylinos.cn>
    virtiofs: fix potential unmount or device removal hang due to stuck FORGETs

Matt Turner <mattst88@gmail.com>
    parisc: unwind: Stop at interruptions from user space

John David Anglin <dave.anglin@bell.net>
    parisc: uaccess: Avoid double evaluation of ptr in __get_user()

Zhang Jiao <zhangjiao2@cmss.chinamobile.com>
    parisc: fix incorrect resource flags assignment in eisa_probe()

Matt Turner <mattst88@gmail.com>
    parisc: Don't sleep with pdc_lock held when taking down a CPU

Matt Turner <mattst88@gmail.com>
    parisc: Don't enable interrupts in ipi_interrupt()

Matt Turner <mattst88@gmail.com>
    parisc: align the boot wrapper's page-aligned BSS

Stefan Ghetu <stefan.ghetu@nxp.com>
    nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

James Hilliard <james.hilliard1@gmail.com>
    nvmem: layouts: onie-tlv: check both field header and value bounds

Sanman Pradhan <psanman@juniper.net>
    nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Guixin Liu <kanie@linux.alibaba.com>
    nvme: trace the Set Features Save bit from the right position

Guixin Liu <kanie@linux.alibaba.com>
    nvme: guard nvme_strlen() against all-space strings

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: bound the reservation report retry loop

Zhenwen Liang <zhenwenliang@google.com>
    nvme-tcp: avoid overflow in the R2T length check

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-fc: initialize I/O queues added during reconnect

Guixin Liu <kanie@linux.alibaba.com>
    nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()

SJ Park <sj@kernel.org>
    mm/damon/core: make kdamond freezable

Jernej Skrabec <jernej.skrabec@gmail.com>
    mmc: sunxi: Report manual stop errors correctly

Samarth Narang <samarth.colleges@gmail.com>
    mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Hans de Goede <johannes.goede@oss.qualcomm.com>
    mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Christophe Kerello <christophe.kerello@foss.st.com>
    mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Christophe Kerello <christophe.kerello@foss.st.com>
    mmc: mmci: stm32: release the delay block before enabling it

Mateusz Nowicki <mateusz.nowicki@posteo.net>
    mmc: mmci: do not count a data CRC error as a complete transfer

Xiaolei Wang <wangxiaolei01@kaihong.com>
    mmc: core: use GFP_NOIO for SD cache flush buffers

Michael Haener <michael.haener@siemens.com>
    mmc: core: saturate erase timeout instead of overflowing

Zhu Ling <zhuling2709@phytium.com.cn>
    mmc: core: Mark the end of a truncated scatterlist

Michael Haener <michael.haener@siemens.com>
    mmc: add ISSI IS22TF128G to fixed secure erase time quirk

Ho Jie Feng <hjf3108@gmail.com>
    memstick: ms_block: don't erase the old block of an unmapped LBA

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    memstick: ms_block: Fix potential block buffer leak

Thomas Fourier <fourier.thomas@gmail.com>
    memstick: ms_block: fix double free in msb_ftl_initialize() error path

Ho Jie Feng <hjf3108@gmail.com>
    memstick: mspro_block: wait for running dispatches in mspro_block_stop()

Ho Jie Feng <hjf3108@gmail.com>
    memstick: mspro_block: don't hand a finished request back to the host

Changyul Lee <lcy8047@gmail.com>
    memstick: core: Remove the host ID after device_del()

Arpith Alexander <arpith99@gmail.com>
    media: ivsc: csi: Add sensor node in bound callback

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Reject keyring creation with overridden credentials

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Return user session keyring on lookup

Zhenwen Liang <zhenwenliang@google.com>
    KEYS: trusted: Wait for RCU callbacks before module unload

Zhenwen Liang <zhenwenliang@google.com>
    KEYS: encrypted: Wait for RCU callbacks before module unload

Guicai Ma <maguicai@kylinos.cn>
    KEYS: Protect key instantiation and rejection against type removal

Lee Jones <lee@kernel.org>
    Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing

Guo Zihao <guozh23@xiaopeng.com>
    Input: xen-kbdfront - bound the backend-supplied keycode

Lee Jones <lee@kernel.org>
    Input: wacom_w8001 - use reinit_completion() in w8001_command()

Lee Jones <lee@kernel.org>
    Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()

Fil Dunsky <filipp.dunsky@gmail.com>
    Input: sx8654 - use the SX8650 soft-reset register

Pooyan Azad <pooyan.azadparvar@gmail.com>
    Input: raydium_i2c_ts - validate report parameters

Lee Jones <lee@kernel.org>
    Input: pinephone-keyboard - request IRQ before registering input device

Wentao Liang <vulab@iscas.ac.cn>
    Input: pinephone-keyboard - fix firmware node reference leak

Lee Jones <lee@kernel.org>
    Input: matrix_keypad - only stop and start active device across sleep

Lee Jones <lee@kernel.org>
    Input: cyapa - validate firmware image size in cyapa_pip_check_fw()

Andy Taylor <a.taylor.4086@gmail.com>
    Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Igor Sousa <contato@igorsousa.com>
    Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Eason <jaojame6@gmail.com>
    Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Lee Jones <lee@kernel.org>
    Input: axp20x-pek - skip IRQ handling during sleep without input device

Lee Jones <lee@kernel.org>
    i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer

Nilesh Javali <njavali@marvell.com>
    scsi: qla2xxx: Take the port from ISP control/status

Mario Limonciello <mario.limonciello@amd.com>
    Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_easrc: fix lock leak in release_context()

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Defer probe until power domains are available

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks

Jason Xing <kerneljasonxing@gmail.com>
    net: reset the mac header in __dev_direct_xmit()

James Clark <jjc@jclark.com>
    net: phy: broadcom: fix two-step P2P timestamping

Curtis McBurney <cmcburney@telcobridges.com>
    net: keep txq->trans_start on repeated netif_tx_stop_queue()

Keisuke Tsukuda <tkdkei@outlook.jp>
    net: fec: fix TSO DMA mapping failure handling

Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
    net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Wentao Liang <vulab@iscas.ac.cn>
    net/x25: release the route on a nonblocking connect

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: act_gate: bound the cycle time and start time arithmetic

Todd Freed <toddfreed@meta.com>
    net/mlx5e: ring the tx doorbell when an accel offload drops a packet

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown

Jiri Slaby (SUSE) <jirislaby@kernel.org>
    serial: rp2: remove ports on IRQ request failure in probe

Hyunjung Ko <hj351016@gmail.com>
    phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free

Štěpán Dalecký <daleckystepan@gmail.com>
    phy: marvell: a3700-comphy: Guard missing polarity argument

Oliver F. Brown <oliver.brown@oss.nxp.com>
    phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    seg6: check segments_left in the pulled SRH to fix an out-of-bounds read

Lin Jiapeng <jiapenglin@tencent.com>
    sctp: preserve the peer transport during INIT error cleanup

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    uprobes: Add missing read memory barrier in prepare_uprobe()

David Carlier <devnexen@gmail.com>
    tracing: Do not cache the event across trace_pipe splice calls

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tun: clear the socket file pointer on release to fix a struct file UAF

Paul Moses <p@1g4.org>
    tcp: Skip congestion control updates for the same instance

Amir Hosseini <me@amir.fyi>
    tcp: avoid table_perturb overflow on single node hosts

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tap: clear the socket file pointer on release to fix a struct file UAF

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    mac802154: validate pinned interface before beacon transmission

Petr Vaganov <petrvaganoff@gmail.com>
    mac802154: fix uninit-value in ieee802154_header_create()

Xuanqiang Luo <luoxuanqiang@kylinos.cn>
    mac802154: avoid extra skb references in RX queues

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: serialize receive permission checks with IPC_SET

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: keep expelled receivers from taking new messages

Maoyi Xie <maoyixie.tju@gmail.com>
    ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Patrick Delaunay <patrick.delaunay@foss.st.com>
    cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup: don't lose a task in css_task_iter when a migration fails

Ido Schimmel <idosch@nvidia.com>
    bridge: mcast: Fix source list rollback on failure

Roman Gushchin <roman.gushchin@linux.dev>
    6lowpan: fix netdev_priv() type confusion in lowpan_event()

Johan Hovold <johan@kernel.org>
    tty: reset ldisc to N_TTY on reopen after hangup

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Let the reader spin on head page update

Sung Byeongchan <tjdqudcks0424@naver.com>
    safesetid: use real GID for GID policy lookup

Orgad Shaneh <orgads@gmail.com>
    mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8

Markus Klotzbuecher <mk@mkio.de>
    spi: omap2-mcspi: lock the DMA request bit updates

Gabor Juhos <j4g8y7@gmail.com>
    mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

JaeGwon Go <ceo@logictree.app>
    thunderbolt: Send header-only XDomain properties changed response

Mika Westerberg <mika.westerberg@linux.intel.com>
    thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Lee Jones <lee@kernel.org>
    thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()

Lee Jones <lee@kernel.org>
    thermal: int3400: Clean up ODVP attributes after unregistering thermal zone

Alex Kononov <alex@albefly.com>
    usb: xhci: Demote isoch buffer overrun message to debug level

Chien Kun Niu <rickyniu@google.com>
    xhci: Give back URB under lock in xhci_urb_dequeue()

Fang Xieyan <fangxy@xiaopeng.com>
    usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer

Yu Zhang <yuz08559@gmail.com>
    usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure

Xu Rao <raoxu@uniontech.com>
    usb: gadget: f_printer: Fix fsync waiting for active transfers

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: f_printer: use the active RX list in soft reset

Ingo Rohloff <ingo.rohloff@lauterbach.com>
    usb: gadget: f_fs: register cancellation handler only after request queueing

Ingo Rohloff <ingo.rohloff@lauterbach.com>
    usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.

Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
    usb: gadget: f_ncm: prevent double-free of OS descriptor table

Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
    usb: gadget: f_ncm: do not notify from ncm_set_alt()

Boyan Liu <yymhvert@gmail.com>
    usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Aleksei Berezin <8967858b87@gmail.com>
    usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Fang Xieyan <fangxy@xiaopeng.com>
    usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: ncm: validate the NDP chain before parsing

Yingjie Wang <x-professor@outlook.com>
    usb: gadget: midi2: copy configfs strings for live functions

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: m66592-udc: Free the IRQ before unmapping registers

Kyle Farrell <kaf@nwlink.com>
    usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Alexander Bendezu <alexanderbendezu10@gmail.com>
    usb: gadget: f_phonet: don't call gether_get_ifname() on a non-u_ether netdev

Chaithanya Lagisetty <nagachaithanya9911@gmail.com>
    usb: gadget: f_loopback: fix descriptor leak on unbind

Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
    usb: gadget: f_ecm: do not notify from ecm_set_alt()

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: configfs: zero-terminate Unicode property data

Petr Kracík <petrkr@petrkr.net>
    usb: cdc-acm: Restore CAP_BRK functionality to CH9102

Weihong Guan <weihong.guan@gmail.com>
    USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F

Cunhao Lu <1579567540@qq.com>
    usb: core: hcd: Skip PHY rollback on failed autoresume

Daniel Quolke <daniel.quolke@mailbox.org>
    USB: core: Add RESET_RESUME quirk for Keychron Ultra-Link 8K receiver

Lennard Kittner <lennard@kittner.dev>
    usb: core: Add quirk for HyperX Cloud III S Wireless dongle

Lyude Paul <lyude@redhat.com>
    usb: core: Add quirk for Gigabyte Aorus Waterforce X II AIO coolers

Weiqin Zhu <zwq939681378@gmail.com>
    usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A

Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
    usb: core: quirks: add quirks for Kinesis Advantage keyboard and hub

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: tegra-xudc: Unregister VBUS notifier

Yaohan Li <shunsheng1218@gmail.com>
    usb: gadget: u_audio: call period elapsed under the stream lock

Kyle Farrell <kaf@nwlink.com>
    usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame

Alexey Charkov <alchark@flipper.net>
    usb: gadget: udc: Clear a pending connection when starting the UDC

Anuj Bolewar <bolewara@gmail.com>
    usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Chengyu Liu <lui2012qwq@gmail.com>
    usb: musb: dsps: free the VBUS interrupt before the child teardown

Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
    usb: musb: Disable the D+ pullup during system suspend

Chengyu Liu <lui2012qwq@gmail.com>
    usb: musb: cancel the delayed works after quiescing the interrupt

Ryan Brue <ryanbrue.dev@gmail.com>
    usb: mtu3: don't run gadget completion callbacks with interrupts disabled

Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
    usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

David Pieters <davidpieters1978@gmail.com>
    USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

Danny Zimmer <dzimmer50@googlemail.com>
    USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Miao Li <limiao@kylinos.cn>
    usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Haowen Bai <calvin.bai@ugreen.com>
    usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Thomas Touhey <thomas@touhey.fr>
    usb: storage: add quirks for CASIO calculators

Johan Hovold <johan@kernel.org>
    USB: serial: mct_u232: fix NULL-deref on open() failure

Haowen Tu <tuhaowen@uniontech.com>
    USB: serial: f81232: drain work on failed open

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: do not count psock->ingress_skb as data to read

Beomseok Kim <dilddream31@gmail.com>
    drm/nouveau: Clear fence channel in no-signaling path

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/devfreq: Record idle_time at GPU idle onset

Yige Jiang <yigejiang86@gmail.com>
    drm/mediatek: Keep the mutex node reference across deferred binds

Ben Grisdale <bengris32@protonmail.ch>
    drm/mediatek: dsi: Fix handling of long packet reads

Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
    drm/i915: Reject relocation writes to RO userptr

Krzysztof Karas <krzysztof.karas@intel.com>
    drm/i915/gem: Free sg table on failure to acquire second folio

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/etnaviv: Release context id on failure

Changyul Lee <lcy8047@gmail.com>
    drm/amdkfd: lock event_mutex while counting events for CRIU

Zhu Lingshan <lingshan.zhu@amd.com>
    drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Felix Kuehling <felix.kuehling@amd.com>
    drm/amdkfd: Check ownership of device pages for DMA mapping

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs

Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>
    drm/amdgpu: wait for queued user submissions at suspend

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: reject userptr BOs at address 0

Philipp Stanner <phasta@kernel.org>
    drm/amdgpu: Fix timestamp misordering

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    drm/amdgpu: Fix potential stale ACP domain on initialization failure

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: fix NULL deref in error path

Thomas Zimmermann <tzimmermann@suse.de>
    drm/ast: Add an option to disable Write-Combine

Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
    drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Zhikai Zhai <zhikai.zhai@amd.com>
    drm/amd/display: Power up eDP when detect link

Heikki Krogerus <heikki.krogerus@linux.intel.com>
    usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't leak an orphan when the PM closes its last subflow

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix IPv6 first-fragment protocol decode

Florian Westphal <fw@strlen.de>
    xfrm: policy: fix layer 4 flowi decoding

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix selector matching for IPv6 atomic fragments

Daniel Borkmann <daniel@iogearbox.net>
    ipv6: Implement limits on extension header parsing

Nicolas Dichtel <nicolas.dichtel@6wind.com>
    net: remove '__' from __skb_flow_get_ports()

Nicolas Dichtel <nicolas.dichtel@6wind.com>
    skbuff: kill skb_flow_get_ports()

Florian Westphal <fw@strlen.de>
    xfrm: policy: replace session decode with flow dissector

Florian Westphal <fw@strlen.de>
    xfrm: move mark and oif flowi decode into common code

Florian Westphal <fw@strlen.de>
    xfrm: pass struct net to xfrm_decode_session wrappers

Carlos Maiolino <cem@kernel.org>
    xfs: force all shared extent swap to use rmap shared path

Chris Mason <mason@kernel.org>
    bpf: Destroy inode storage after an RCU grace period

Chris Mason <mason@kernel.org>
    bpf: Reject kprobe_multi links on coming modules

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    gpio: avoid undersized array bitmap in get fastpath

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpiolib: protect gpio_chip with SRCU in array_info paths in multi get/set

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: add SRCU infrastructure to struct gpio_device

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: add the can_sleep flag to struct gpio_device

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: remove GPIO device from the list unconditionally in error path

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpiolib: provide gpiod_to_gpio_device()

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpiolib: reluctantly provide gpio_device_get_chip()

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpiolib: make gpiochip_get_desc() public

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Mani Tofigh <mt4022@columbia.edu>
    net: don't leave napi->timer queued when deleting a napi

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: use scnprintf() in the passthru device_path show

Andreas Kemnade <andreas@kemnade.info>
    gpio: tc358762: fix reset gpio handling

Linus Walleij <linusw@kernel.org>
    ASoC: wsa881x: Move custom workaround to gpiolib-of

Liu Ying <victor.liu@nxp.com>
    drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Nikolay Aleksandrov <razor@blackwall.org>
    net: keep skbs that carry a socket out of gro_cells gro

Anil Kaushik <anilkaushikwireless@gmail.com>
    genetlink: Reject joining multicast groups no family owns

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: skip walkers of other tables when a route leaves the tree

Breno Leitao <leitao@debian.org>
    iomap: don't update i_size of block devices on buffered write

Florian Westphal <fw@strlen.de>
    netfilter: conntrack: limit master chain depth

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: sifive: Unregister the GPIO chip on unbind

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Serialize offload stats updates with x->lock

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Give GC list nodes their own storage

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: mxc: Register syscore callbacks after the platform driver

Kyuwon Cho <kyuwoncho18@gmail.com>
    sctp: pick the AUTH key by the data chunk type that is sent

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Shashank Mohan Jain <jain.sm@gmail.com>
    ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Fernando Fernandez Mancera <fmancera@suse.de>
    netfilter: synproxy: prevent unbounded recursion in transmit path

Daniel Machon <daniel.machon@microchip.com>
    net: lan966x: return an error for XDP frames that are not queued

Filipe Manana <fdmanana@suse.com>
    btrfs: fix return value to report partial success for direct IO writes

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: finish the zones of a relocated block group

Andrey Misiurov <amisiurov@cloudlinux.com>
    ieee802154: keep the original error after a netns rollback

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length

Fei Shao <fshao@chromium.org>
    drm/mediatek: Validate gamma_lut size

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE

Cen Zhang <zzzccc427@gmail.com>
    xfrm: hold migrated states through rollback

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

Damien Le Moal <dlemoal@kernel.org>
    ata: libata-core: disable LPM on ADATA SU680 SSD

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Disable LPM on ST2000DM008-2FR102

Damien Le Moal <dlemoal@kernel.org>
    ata: libata: Use QUIRK instead of HORKAGE

Damien Le Moal <dlemoal@kernel.org>
    ata: libata: Rename ata_dma_blacklisted()

Damien Le Moal <dlemoal@kernel.org>
    ata: libata: Change ata_dev_knobble() to return a bool

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Add ATA_HORKAGE_NOLPM for all Crucial BX SSD1 models

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Add ATA_HORKAGE_NOLPM for Apacer AS340

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Add ATA_HORKAGE_NOLPM for AMD Radeon S3 SSD

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Add ATA_HORKAGE_NOLPM for Crucial CT240BX500SSD1

William A. Kennington III <william@wkennington.com>
    USB: cdc-acm: refuse writes after disconnect

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when splicing from sockets

Michal Luczaj <mhal@rbox.co>
    net: splice: Drop unused @pipe

Mario Limonciello <mario.limonciello@amd.com>
    PCI: Cache bridge firmware secondary bus number

Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
    PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix incorrect pull-up reporting

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied

Haipeng Lin <jimmie.lin@gmail.com>
    pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix a use-after-free bug in system shutdown path

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: tps6586x: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: twl6040: Fix firmware node reference count underflow

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: cdev: don't report a failed line read as an edge

Chengyu Liu <lui2012qwq@gmail.com>
    usb: phy: gpio-vbus: free the interrupt before cancelling the work

Dean Sellers <dean@sellers.id.au>
    gpio: pca953x: restore output registers before direction on resume

Yifan Feng <evanfengff@gmail.com>
    ftrace: Reject "!!" in front of a set_ftrace_filter command

Kalesh Singh <kaleshsingh@google.com>
    mm: swap: make swap_header badpages a flexible array

Philipp Stanner <phasta@kernel.org>
    dma-buf: dma-fence: Fix timestamp misordering

zhangchujun <zhangchujun@cmss.chinamobile.com>
    efivarfs: fix off-by-one in efivar_validate() variable name matching

Ard Biesheuvel <ardb@kernel.org>
    efi: efivars: Don't dereference NULL __efivars in efivar_lock()

Ard Biesheuvel <ardb@kernel.org>
    efi: Don't destroy runtime workqueue on efisubsys_init() failure

Ard Biesheuvel <ardb@kernel.org>
    efi/zboot: arm64: Add missing barrier after cache maintenance

Mikko Perttunen <mperttunen@nvidia.com>
    arm64: tegra: Override ethernet FIFO sizes on Tegra194

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: mm: Add an ISB after remapping the KPTI page-table slot

Daniel Wade <danjwade95@gmail.com>
    scsi: target: iscsi: Queue login_work under sk_callback_lock

John Garry <john.garry@linux.dev>
    scsi: core: Clear cmd->flags for terminal queuing error

Louis Sautier <sautier.louis@gmail.com>
    scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Weibin Liu <liuwb@xiaopeng.com>
    scsi: mpt3sas: Validate data_out size before SMP link-reset check

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Weidong Wang <weidongw@illinois.edu>
    scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Laurence Oberman <loberman@redhat.com>
    scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Rosen Penev <rosenp@gmail.com>
    hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Rosen Penev <rosenp@gmail.com>
    hwmon: (it87) Clamp limit values before converting them

Pengpeng Hou <hppiscas@163.com>
    hwmon: (ltq-cputemp) depend on HWMON=y

Pengpeng Hou <hppiscas@163.com>
    hwmon: (lan966x) Select the MMIO regmap backend

Pengpeng Hou <hppiscas@163.com>
    hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (emc2305) fix division by zero for a small tach reading

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (tmp513) avoid divide by zero from rounded-down current LSB

Praneeth Balasubramanian <praneethb2002@gmail.com>
    hwmon: (it87) Lock the device while reading the temperature sensor type

Guenter Roeck <linux@roeck-us.net>
    hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices

Jun Yang <junvyyang@tencent.com>
    sctp: preserve stream scheduler across outq teardown

Felix K. <fk@mutemail.de>
    wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix K. <fk@mutemail.de>
    wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us

Shunsuke Nagashima <shunsuke@nagashi.ma>
    wifi: ath10k: fix status of bundled mgmt tx completions

Piyus Kedia <piyus@iiitd.ac.in>
    can: j1939: do not pass a NULL skb to the socket layer

Felix Hoffmann <f3lix.dev@gmx.de>
    can: j1939: avoid address-claim timer deadlock

Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
    can: mcp251x: deliver the TX echo before RX frames of the same pass

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: reject socket options while a transfer is active

Oliver Hartkopp <socketcan@hartkopp.net>
    can: bcm: copy the CAN frames outside of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state

Marc Kleine-Budde <mkl@pengutronix.de>
    can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

J Sangster <jdsangster24@gmail.com>
    ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Walter Weber <walter.weber@rwth-aachen.de>
    ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Prohibit linking from/to OSS substream

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Reject hw_params with buffer size changes while mmapped

Hao Ge <hao.ge@linux.dev>
    ALSA: pcm: derive the audio timestamp for the DEFAULT type

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: MGMT: Retain the selected legacy advertising schedule ID

Ruide Cao <caoruide123@gmail.com>
    l2tp: revalidate IPv6 flowlabel after ancillary data

Ruide Cao <caoruide123@gmail.com>
    ipv6: raw: revalidate flowlabel after ancillary data

Vincent Jardin <vjardin@free.fr>
    ipv6: check the scope of the best source address candidate in a VRF

Ruide Cao <caoruide123@gmail.com>
    ipv6: udp: revalidate flowlabel after ancillary data

Xiang Mei <xmei5@asu.edu>
    udp: unlink GSO segments before per-segment receive

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal

Runyu Xiao <runyu.xiao@seu.edu.cn>
    memory: fsl_ifc: guard optional NAND IRQ cleanup

Jingyi Sun <1045704958@qq.com>
    sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Artem Utkin <thesame.personal@gmail.com>
    ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Miroslav Cimerman <mc@raidlab.org>
    btrfs: zoned: skip missing devices when releasing active zone reservations

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() for async commits

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() when committing

Qiliang Yuan <odys.yuan@gmail.com>
    jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Yichong Chen <chenyichong@uniontech.com>
    ext4: fix the logical block counter overflow in indirect migration

Yichong Chen <chenyichong@uniontech.com>
    ext4: drop tmp inode ownership before migration cleanup

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when starting a fast commit

lty <781735889@qq.com>
    ext4: propagate errors from fast commit block cleanup

lty <781735889@qq.com>
    ext4: propagate errors from fast commit i_blocks replay

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when initializing inode tables

lty <781735889@qq.com>
    ext4: propagate errors from fast commit bitmap rebuild

Yichong Chen <chenyichong@uniontech.com>
    ext4: don't free the tmp_inode tree after a partial migration swap

Deepanshu Kartikey <kartikey406@gmail.com>
    ext4: add bounds check for e_value_offs in ext4_read_inline_data

lty <781735889@qq.com>
    ext4: propagate errors from fast commit create replay

Qiliang Yuan <odys.yuan@gmail.com>
    ext4: fix shrinker scan budget accounting in ext4_es_scan()

Jan Kara <jack@suse.cz>
    ext4: Fix maximum orphan file size check

ThangNN99 <ngocthang2710.1999@gmail.com>
    ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Yichong Chen <chenyichong@uniontech.com>
    ext4: cap migration extent length at EXT_INIT_MAX_LEN

Yichong Chen <chenyichong@uniontech.com>
    ext4: don't clobber the migration error in ext4_ext_migrate()

Yichong Chen <chenyichong@uniontech.com>
    ext4: clear journal restart indication after inserting extent

Zhan Xusheng <zhanxusheng1024@gmail.com>
    ext4: fix readdir position truncation on 32-bit kernels

guolingxing <guolingxing@tju.edu.cn>
    ext4: fix buffer_head leak in ext4_ind_map_blocks() error path

Kaixuan Li <kaixuanli0131@gmail.com>
    ext4: don't read past the UAPI struct in GROUP_ADD

Lukas Czerner <lukas@czerner.cz>
    ext4: fix failed migrate freeing extent tree blocks

Jiaming Zhang <r772577952@gmail.com>
    ext4: clear in-inode xattr space before adding the first xattr

guolingxing <guolingxing@tju.edu.cn>
    ext4: record writeback error when discarding pages on failed delalloc

Daejun Park <daejun7.park@samsung.com>
    ext4: don't cache unzeroed blocks as written after a failed zeroout

Hsiu-Hsien Lee <swinds24@gmail.com>
    ext4: don't fail journal recovery on an incomplete fast commit

Daejun Park <daejun7.park@samsung.com>
    ext4: skip holes when shrinking the extent tree in fast commit replay

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() when checkpointing

Daejun Park <daejun7.park@samsung.com>
    jbd2: don't start a fast commit while the journal is marked empty

Hengyu Liang <hengyul@cs.unc.edu>
    ext4: do not report inline conversion allocation failures as fs errors

Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
    ext4: validate inode block references during fast commit replay

guolingxing <guolingxing@tju.edu.cn>
    ext4: report unwritten extent conversion failures as writeback errors

Peter Zijlstra <peterz@infradead.org>
    perf: Fix perf_remove_from_context() event scheduling

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: test emptying tree while RCU reading

Andreas Ziegler <dev@andreas-ziegler.de>
    KVM: nSVM: Restore !CONFIG_KVM_HYPERV stub for nested_svm_is_l2_tlb_flush_hcall()

Vitaly Kuznetsov <vkuznets@redhat.com>
    KVM: x86: Introduce helper to handle Hyper-V paravirt TLB flush requests

Vitaly Kuznetsov <vkuznets@redhat.com>
    KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC

Vitaly Kuznetsov <vkuznets@redhat.com>
    KVM: x86: Introduce helper to check if auto-EOI is set in Hyper-V SynIC

Vitaly Kuznetsov <vkuznets@redhat.com>
    KVM: x86: Move Hyper-V partition assist page out of Hyper-V emulation context

David Carlier <devnexen@gmail.com>
    tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays

Cong Nguyen <congnt264@gmail.com>
    gpio: omap: do not unprepare the debounce clock twice on probe failure

Brian Norris <briannorris@chromium.org>
    tracing: Properly match strings that start with numbers

Steven Rostedt <rostedt@goodmis.org>
    ftrace: Use guard for match_records()

Wenwu Hou <hwenwur@gmail.com>
    tracing/hwlat: Do the latency calculations in nanoseconds

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: zero the reply region of the argument buffer

Hou Tao <houtao1@huawei.com>
    virtiofs: use GFP_NOFS when enqueuing request through kworker

Chris Mason <mason@kernel.org>
    tcp: bound the rto_min of a route in tcp_rto_min()

Chris Mason <mason@kernel.org>
    tcp: don't let __tcp_set_rto() return 0

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    ALSA: memalloc: Fix DMA allocation retry cleanup

Julius Bairaktaris <julius@bairaktaris.de>
    net: make room for the tunnel header in skb_segment_list()

Jiawen Liu <1298662399@qq.com>
    gpio: omap: handle debounce clock preparation failure

Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
    gpio: omap: Convert to platform remove callback returning void

Omar Ramadan <omar@blockcast.net>
    amt: make pre-query report drops visible

Omar Ramadan <omar@blockcast.net>
    amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP

Alexey Charkov <alchark@gmail.com>
    net: via-rhine: Stop the NIC on platform device shutdown

Changyul Lee <lcy8047@gmail.com>
    net/mlx5e: Hold sync_lock while resetting VXLAN ports

Guangshuo Li <lgs201920130244@gmail.com>
    zonefs: check multiplication overflow in zonefs_fname_to_fno()

Gaurav Suman <gauravsuman007@gmail.com>
    ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
    ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Henry Zhang <henryzhang62@gmail.com>
    drm/vc4: dsi: Set the transfer result before completing the transfer

Henry Zhang <henryzhang62@gmail.com>
    drm/vc4: dsi: Register the PHY clock provider with devm

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5: fix RX ring stall on frames from inactive ports

Kalpesh Solanki <skalpesh942@gmail.com>
    tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Wajeeh Atrash <atrwajee@amazon.com>
    net: ena: set admin device pointer before queue allocations

Avi Weiss <thnkslprpt@gmail.com>
    net: ena: avoid double-counting TX DMA mappings on failure

Dave Jiang <dave.jiang@intel.com>
    nvdimm/namespace: Nest mapping locks under the bus lock

Michael McAllister <me@michaelmcallister.org>
    Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Hex Lindqvist <hex@freenixos.com>
    Bluetooth: btintel: Don't log unsupported debug features as an error

Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
    ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: use a raw spinlock for the GPIO regmap

Kalpesh Solanki <skalpesh942@gmail.com>
    bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave

Gu Bin <gubin@cmss.chinamobile.com>
    tools: gpio: gpio-watch: do not clobber errno on read error

Dan Carpenter <error27@gmail.com>
    drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Xin Long <lucien.xin@gmail.com>
    sctp: validate SACK pull length against chunk length, not skb length

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    team: validate the length of U32 and S32 option data

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    net: dcb: flush rewrite table on device unregister

Alison Schofield <alison.schofield@intel.com>
    cxl/region: Reject a repeat write of an endpoint decoder to targetN

Davidlohr Bueso <dave@stgolabs.net>
    cxl/region: Restore a target's position from its slot after sorting

Ben Grisdale <bengris32@protonmail.ch>
    regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge

Valerio Setti <vsetti@baylibre.com>
    ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
    ASoC: add common snd_soc_ret() and use it

Ian Forbes <ian.forbes@broadcom.com>
    drm/vmwgfx: Check whether CRTC is active when updating planes

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Piyus Kedia <piyus@iiitd.ac.in>
    Bluetooth: L2CAP: clear the SDU before the receive callback

Sinan Turunc <enscrpt@pm.me>
    ALSA: usx2y: Account for every period a URB completes

Platon Miller <platon.ksenzenkokk@gmail.com>
    nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: reject invalid write-protect feature values

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: clean up DH group state on initialization failure

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    ALSA: compress: Set metadata_set only after successful callback

Julian Anastasov <ja@ssi.bg>
    ipvs: do not create conns from packets with port 0

Julian Anastasov <ja@ssi.bg>
    ipvs: update flags and seqs in backup server under lock

Henry Martin <bsdhenrymartin@gmail.com>
    bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Sergei Nizovtsev <snizovtsev@cloudlinux.com>
    bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Bo Cao <treebacker@foxmail.com>
    bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Amir Abudubai <amirabudubai@gmail.com>
    Bluetooth: L2CAP: Fix size check for receive buffer space

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Drop the command's sk reference

Chun-Yi Lee <jlee@suse.com>
    Bluetooth: SMP: Fail if local and remote public key X coords match

Sasha Levin <sashal@kernel.org>
    selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule

Michael Ellerman <mpe@ellerman.id.au>
    selftests/powerpc: Convert pmu Makefile to for loop style

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: vhci: Serialize packet reception with device creation

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: vhci: Flush suspend work after removing debugfs

Joas Antonio dos Santos <joasantonio108@gmail.com>
    Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response

Nickolai Zeldovich <nickolai@csail.mit.edu>
    xarray: clear the new head's parent before freeing the old head

Paul Moses <p@1g4.org>
    perf record: Skip affinity for per-thread mmap buffers

Ian Rogers <irogers@google.com>
    perf jevents: Don't encode MSRs with no value

Gu Bin <gubin@cmss.chinamobile.com>
    perf hist: Fix branch_info index for sample weight

Li RongQing <lirongqing@baidu.com>
    perf intel-bts: Free the old snapshot reference array after growing it

Li RongQing <lirongqing@baidu.com>
    perf intel-pt: Free the old snapshot reference array after growing it

Andrew Stellman <astellman@stellman-greene.com>
    nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

Yuho Choi <oss.patchbox@gmail.com>
    nvme-pci: shut down the controller if disabling the HMB fails on suspend

Nickolai Zeldovich <nickolai@csail.mit.edu>
    riscv: mm: Define PAGE_KERNEL_RO

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Keep the rest of the cork after a redirect

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Check that the redirected message is the cork

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Clear the redirect target before the sk_msg prog runs

Chris Mason <mason@kernel.org>
    bpf, sockmap: Don't copy 0 bytes into a full cork

Levi Zim <rsworktech@outlook.com>
    tcp_bpf: Fix copied value in tcp_bpf_sendmsg

Chris Mason <mason@kernel.org>
    bpf, sockmap: Check the TCP state in recvmsg()

Alexei Starovoitov <ast@kernel.org>
    net: Leave sk_stream_wait_memory() once the socket is dead

Chris Mason <mason@kernel.org>
    bpf, sockmap: Check the target of an egress redirect before each send

Chris Mason <mason@kernel.org>
    bpf, sockmap: Give no progs to a TCP listener

Josef Bacik <josef@toxicpanda.com>
    bpf, sockmap: Clear the resume state of a stopped psock

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Subtract all dropped bytes from the return value

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Don't let an SK_PASS verdict cover the next message

Josef Bacik <josef@toxicpanda.com>
    bpf, sockmap: Don't let an SK_DROP verdict stick

Josef Bacik <josef@toxicpanda.com>
    bpf, sockmap: Write sg.start when recvmsg() faults

Saad Anjum <saadanjum239@gmail.com>
    pinctrl: mediatek: common-v2: Fix of_iomap() error check

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

Jacob Moroni <jmoroni@google.com>
    RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Remove shared page mmap entry on alloc_ucontext failure

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration

Saravanan Vajravel <saravanan.vajravel@broadcom.com>
    RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Do not treat CQ error notification as a command completion

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Honor a completion that races with a wait timeout

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Clear stale RCFW resp pointer when wait ends

Serhat Kumral <serhatkumral1@gmail.com>
    RDMA/mthca: Fix off-by-one in mthca_map_user_db()

Wang Haoran <haoranwangsec@gmail.com>
    IB/usnic: fix wild pointer dereference in usnic_ib_qp_grp_dump_rows()

Daniel Schaefer <dhs@frame.work>
    iio: light: hid-sensor-als: Don't read past the end of short fields

Arka Mondal <arka@arkamondal.net>
    iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE

Adriana Kobylak <anoo@us.ibm.com>
    tools/bootconfig: Makefile: Create destination directory

Vincent Donnefort <vdonnefort@google.com>
    tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused

Kwonyong Lee (Null2Root) <larips950@gmail.com>
    perf: Fix use-after-free read of ctx->task in event_function_call()

Qing Wang <wangqing7171@gmail.com>
    perf/core: Preserve parent lost counts in inherited group reads

Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
    fou: unclone skb before changing the outer header on receive

Kyuwon Cho <kyuwon.cho@skku.edu>
    sctp: use GFP_ATOMIC for ASCONF primitives

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: reject implicit connection using service-range sent from connection-oriented socket

Antoine Tenart <atenart@kernel.org>
    tracing/probes: Fix race between probe execution and event file removal

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: check the monitor record length before reading it

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: fix memory leak on error path in tipc_mcast_xmit()

Zhenwen Liang <zhenwenliang@google.com>
    tracing: Order var_set against the variable value in tracing_map

Shenghao Ding <shenghao-ding@ti.com>
    ASoC: tas2781: Fix wrong config count used in fw header parsing

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: report the PWM line's own enable bit

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: don't request the PWM GPIO under a spinlock

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: don't re-mask irqs unmasked during early resume

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: restore suspend-time irq masks under gc->lock

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: fix Armada XP per-CPU mask register save/restore

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too

Rob Herring <robh@kernel.org>
    gpio: Use device_get_match_data()

Joe Damato <joe@dama.to>
    bnxt_en: check HWRM response if completion never arrives

Pengpeng Hou <hppiscas@163.com>
    drm/stm: select REGMAP_MMIO

Sungwoo Kim <iam@sung-woo.kim>
    ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/guc: Reject unsolicited deregister-done G2H

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/guc: Range check GuC-provided engine class and instance

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5/lan969x: don't report host FDB entries to the bridge

James Clark <jjc@jclark.com>
    net: stmmac: xgmac: fix disabling flexible PPS output

James Sawyer <james@jamessawyer.co.uk>
    ipv4: do not trust ICMP-locked PMTU while forwarding

Li RongQing <lirongqing@baidu.com>
    ice: Fix uninitialized ndlist in ice_lag_rebuild()

Uri Dar <udar@nvidia.com>
    net/mlx5: Enter error state on surprise removal

Suyuan Wang <stevewong@hust.edu.cn>
    i2c: sh_mobile: Disable runtime PM on probe failure

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup/freezer: test the freeze trap bit under siglock

Zinan Zhou <zinan@mieulab.com>
    drm/meson: constrain the DW-HDMI regmap range

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Reject extra positional operands

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Preserve arrays starting with an empty value

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_ocf: Fix calculation GDS values length

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_tty: Bail out on invalid GDS entry

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp: Bail out on invalid GDS entry

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Correct wscale mismatch in tcp_acceptable_seq().

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: prepare the virtio header before reserving an RX frame

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Skip active TFO blackhole detection for passive sockets.

Lorenzo Golluscio <gollusciolorenzo@gmail.com>
    ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending stream messages

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending IO messages

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Acknowledge the NQ before completing NAPI

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip6_gre: return the full header length from ip6gre_header()

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip6_gre: clear the optional GRE fields in ip6gre_header()

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip_gre: clear the optional GRE fields in ipgre_header()

Dragos Tatulea <dtatulea@nvidia.com>
    net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    rds: free zerocopy cookies when the socket is destroyed

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Fix reqsk abort condition on ICMP errors.

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().

David Westen <davidlwesten@gmail.com>
    net: wwan: iosm: return the callback result of synchronous tasks

Yifan Feng <evanfengff@gmail.com>
    erofs: keep the current mount options on remount

Risto Pajula <or.pajula@gmail.com>
    drm/nouveau/fifo: use global nonstall event on legacy FIFO

Jinke Han <jinkehan@didiglobal.com>
    x86/kprobes: Fix boundary check in insn_jump_into_range()

Pufan Jin <cyan2254650260@gmail.com>
    drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Copy back only replay_esn after an IPsec ESN update

Mohammad Shahid <mdshahid03@gmail.com>
    tcp: fix division by zero in tcp_cong_avoid_ai()

Yifei Sun <yifei.sun@inria.fr>
    ipv4: keep scanning the leaf when a nexthop object is unusable

Changyul Lee <lcy8047@gmail.com>
    slimbus: messaging: hold lock until transaction is completed

Tao Zou <zoutao@linux.alibaba.com>
    scsi: target: tcmu: Fix inode use-after-free in global data block pool

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: check for halted host before accessing virt devices in xhci_check_args()

Liyin Zhang <liyin.zhang.cn@windriver.com>
    spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Kyuwon Cho <kyuwoncho18@gmail.com>
    wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA

Eduard Zateev <hackerowskiy@gmail.com>
    wifi: mac80211: use owner vif for AP VLAN station TXQs

Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
    tee: optee: allocate a bitmap for all valid notification keys

Sven Eckelmann <sven@narfation.org>
    batman-adv: clear skbuff timestamp on send

Jens Axboe <axboe@kernel.dk>
    io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop

Namjae Jeon <linkinjeon@kernel.org>
    ksmbd: fix durable reconnect context parsing

ChenXiaoSong <chenxiaosong@kylinos.cn>
    smb: move create_durable_reconn to common/smb2pdu.h

ZhaoJinming <zhaojinming@uniontech.com>
    Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Eric Dumazet <edumazet@google.com>
    ipv6: fix potential UAF caused by ip6_forward_proxy_check()

Frank Sorenson <sorenson@redhat.com>
    smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2

Yuchao Zhang <ndaugoing@gmail.com>
    wifi: mac80211: drop oversized fragments to avoid extra_len overflow

Nicholas Carlini <nicholas@carlini.com>
    ksmbd: fix share_conf UAF in tree_conn disconnect

Doruk Tan Ozturk <doruk@0sec.ai>
    net: usb: ipheth: fix carrier_work UAF on disconnect

David Collin <davidcollin899@gmail.com>
    usb: dwc3: host: fix dangling xhci pointer on init failure

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Marek Szyprowski <m.szyprowski@samsung.com>
    usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit

Tejun Heo <tj@kernel.org>
    workqueue: Fix drain_workqueue() missing work items chained across pwqs

Tina Zhang <zhang_wei@open-hieco.net>
    x86/cpu/hygon: Work around XSAVES Erratum 1386

Zihan Xi <zihanx@nebusec.ai>
    xfrm: espintcp: select receive path by skb protocol

Zhiling Zou <zhilinz@nebusec.ai>
    xfrm: ipcomp: account full fragment pages in truesize

Jason Xing <kerneljasonxing@gmail.com>
    xsk: set network header on skb at generic transmit

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on subflows falling back at the handshake

Steven Rostedt <rostedt@goodmis.org>
    tracing/probes: Zero out faulted dereferenced fields

Jeff Barnes <jeffbarnes@linux.microsoft.com>
    tracing/user_events: Fail fork when event state duplication fails

Nhat Tran <nhat.tranminhk2@gmail.com>
    watchdog: core: Don't report time left for a stopped watchdog

Dominik Maier <dmnk@google.com>
    mptcp: gate diag sequence counters on CAP_NET_ADMIN

Atish Patra <atishp@meta.com>
    x86/entry: Make SafeRET robust also against NMIs

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    scsi: target: iscsi: Run the Time2Retain handler in process context

Henry Martin <bsdhenrymartin@gmail.com>
    mm: report all-zero cachestat for DAX mappings

Fabrice Gasnier <fabrice.gasnier@foss.st.com>
    usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

Yige Jiang <yigejiang86@gmail.com>
    virtio: Release the OF node when unregistering the device

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Hold file reference in splice buffer_ref

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags

Eric Dumazet <edumazet@google.com>
    net: restrict SO_RESERVE_MEM to TCP sockets and cap max value

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on passive TFO subflows becoming established

Nicolas Brainez <nicolas@brainez.net>
    efistub/x86: Fix the size type of the Apple properties protocol

Yang Erkun <yangerkun@huawei.com>
    nfs: use nfsi->rwsem to protect traversal of the file lock list

Trond Myklebust <trond.myklebust@hammerspace.com>
    NFSv4: nfs4_do_open() is incorrectly triggering state recovery

Mark Syms <mark.syms@citrix.com>
    smb: client: don't truncate the file when punching a hole

Sasha Levin <sashal@kernel.org>
    Revert "xprtrdma: Fix ep kref imbalance on ADDR_CHANGE"

Yao Sang <sangyao@kylinos.cn>
    nvme: fix command effects log lifetime for multipath heads

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Return immediately when manage_oob() returns NULL for 0-length buffer.

Eric Dumazet <edumazet@google.com>
    net: skbuff: do not leave stale header offsets after pskb_carve()

Ard Biesheuvel <ardb@kernel.org>
    arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h

Ard Biesheuvel <ardb@kernel.org>
    xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Dong Chenchen <dongchenchen2@huawei.com>
    xfrm: Fix dev use-after-free in xfrm async resumption

Dong Chenchen <dongchenchen2@huawei.com>
    net: iptunnel: fix stale transport header during tunnel decapsulation

Hungyu Lin <dennylin0707@gmail.com>
    block: fix discard alignment for non-power-of-two granularities

Vineet Gupta <vineet.gupta@linux.dev>
    kbuild: move gcc's -Wconstant-logical-operand to W=2

Christian Brauner <brauner@kernel.org>
    net: don't leak pidfds through a short SO_PEERPIDFD optlen

Wentao Guan <guanwentao@uniontech.com>
    inet: reject unhashed sockets during timewait purge

Christian Brauner <brauner@kernel.org>
    ipv4: use check_net()

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: use NOFS when allocating while splitting folios

Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
    mm: use PFN_PHYS() in phys_mem_access_prot()

David Hildenbrand (Arm) <david@kernel.org>
    mm/migrate: allocate destination folios before locking a batch

David Hildenbrand (Arm) <david@kernel.org>
    mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

Jinjie Ruan <ruanjinjie@huawei.com>
    net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Andrew Kreimer <algonell@gmail.com>
    net: hinic: Fix typo in dev_err message

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: fix one-byte overflow in configfs string show callbacks

Chris Mason <mason@kernel.org>
    tcp: drain the queues of a listen() that fails

Eric Dumazet <edumazet@kernel.org>
    tcp: purge Fast Open RST queue when listen() fails

Eric Dumazet <edumazet@google.com>
    inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Exclude alignment padding from bootconfig max size

Henry Martin <bsdhenrymartin@gmail.com>
    net: fix xfrm_state refcount underflow and leak in skb_ext COW

Jakub Sitnicki <jakub@cloudflare.com>
    net: Make skb_ext_put_mctp() idempotent

Jakub Sitnicki <jakub@cloudflare.com>
    net: Make skb_ext_put_sp() idempotent

Chris Mason <mason@kernel.org>
    lsm: put the copy up creds when an LSM hook fails

Christian Brauner <brauner@kernel.org>
    fs: reintroduce SB_I_MULTIROOT

Hyunwoo Kim <imv4bel@gmail.com>
    mptcp: fix use-after-free of the subflow context on the delegated list

Chris Mason <mason@kernel.org>
    mm/migrate_device: fix ksmd oops on a migrated KSM page

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/migrate_device: fix use-after-free of the anon rmap

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: flush dirty file PMDs before removing rmap

Christian Brauner <brauner@kernel.org>
    namespace: allow bind mounts of ephemeral procfs files again

David Hildenbrand (Arm) <david@kernel.org>
    mm: flush stale TLB entries before installing a CoW'ed folio

David Hildenbrand (Arm) <david@kernel.org>
    mm/vmscan: flush deferred writable TLB entries before unlocking the folio

Daniel Wade <danjwade95@gmail.com>
    mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Henry Martin <bsdhenrymartin@gmail.com>
    net: initialize sk_peer_lock in cloned sockets

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: bound zone append to BIO_MAX_VECS segments

Christoph Hellwig <hch@lst.de>
    block: remove bio_add_zone_append_page

Andrew Morton <akpm@linux-foundation.org>
    ocfs2: unregister the JBD2 shrinker before journal shutdown


-------------

Diffstat:

 Documentation/bpf/map_sockmap.rst                  |   4 +-
 Documentation/networking/ip-sysctl.rst             |   2 +-
 Documentation/security/keys/core.rst               |   7 +-
 Documentation/watchdog/watchdog-parameters.rst     |   7 -
 Makefile                                           |   4 +-
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi   |   1 +
 arch/arm64/boot/dts/nvidia/tegra194.dtsi           |   3 +
 arch/arm64/include/asm/neon-intrinsics.h           |  24 +-
 arch/arm64/lib/Makefile                            |   3 +-
 arch/arm64/lib/xor-neon-init.c                     |  40 ++
 arch/arm64/lib/xor-neon.c                          |  48 +-
 arch/arm64/lib/xor-neon.h                          |  37 ++
 arch/arm64/mm/proc.S                               |   1 +
 arch/parisc/boot/compressed/vmlinux.lds.S          |   3 +
 arch/parisc/include/asm/uaccess.h                  |   5 +-
 arch/parisc/kernel/smp.c                           |  11 +-
 arch/parisc/kernel/unwind.c                        |  17 +
 arch/riscv/include/asm/pgtable.h                   |   1 +
 arch/x86/entry/entry_64.S                          |   8 +-
 arch/x86/include/asm/kvm_host.h                    |   2 +-
 arch/x86/include/asm/nospec-branch.h               |  86 ++--
 arch/x86/kernel/cpu/bugs.c                         |  39 --
 arch/x86/kernel/cpu/hygon.c                        |  27 ++
 arch/x86/kernel/kprobes/opt.c                      |   2 +-
 arch/x86/kvm/hyperv.h                              |  32 +-
 arch/x86/kvm/kvm_onhyperv.h                        |  20 +
 arch/x86/kvm/lapic.c                               |   5 +-
 arch/x86/kvm/svm/hyperv.h                          |   4 +
 arch/x86/kvm/svm/nested.c                          |  10 +-
 arch/x86/kvm/svm/svm_onhyperv.c                    |  10 +-
 arch/x86/kvm/vmx/nested.c                          |  10 +-
 arch/x86/kvm/vmx/vmx.c                             |  14 +-
 arch/x86/kvm/x86.c                                 |   4 +-
 arch/x86/lib/retpoline.S                           |   6 +-
 block/bio.c                                        |  33 --
 block/blk-lib.c                                    |  28 +-
 drivers/ata/ahci.c                                 |  14 -
 drivers/ata/libata-core.c                          | 520 +++++++++++----------
 drivers/ata/libata-sata.c                          |   2 +-
 drivers/ata/libata-scsi.c                          |   9 +-
 drivers/ata/libata-sff.c                           |  10 +-
 drivers/ata/libata-transport.c                     |   6 +-
 drivers/ata/pata_it821x.c                          |   4 +-
 drivers/ata/sata_sil.c                             |   2 +-
 drivers/bluetooth/btintel.c                        |  11 +-
 drivers/bluetooth/btrtl.c                          |   9 +-
 drivers/bluetooth/hci_h4.c                         |   5 +
 drivers/bluetooth/hci_mrvl.c                       |  14 -
 drivers/bluetooth/hci_serdev.c                     |  46 +-
 drivers/bluetooth/hci_vhci.c                       |   5 +
 drivers/char/mem.c                                 |   2 +-
 drivers/clk/samsung/clk-exynos-audss.c             |  33 +-
 drivers/clk/samsung/clk-exynos5-subcmu.c           |  27 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |  10 +-
 drivers/cxl/core/region.c                          |  11 +-
 drivers/dma-buf/dma-fence.c                        |   9 +
 drivers/firmware/efi/efi.c                         |   6 +-
 drivers/firmware/efi/libstub/arm64.c               |   1 +
 drivers/firmware/efi/libstub/efistub.h             |   8 +-
 drivers/firmware/efi/libstub/x86-stub.c            |   6 +-
 drivers/firmware/efi/vars.c                        |   4 +-
 drivers/gpio/gpio-davinci.c                        |   9 +-
 drivers/gpio/gpio-mmio.c                           |   4 +-
 drivers/gpio/gpio-mvebu.c                          | 192 ++++----
 drivers/gpio/gpio-mxc.c                            |   9 +-
 drivers/gpio/gpio-omap.c                           |  18 +-
 drivers/gpio/gpio-pca953x.c                        |  21 +-
 drivers/gpio/gpio-sifive.c                         |   2 +-
 drivers/gpio/gpio-tps6586x.c                       |   3 +-
 drivers/gpio/gpio-twl6040.c                        |   3 +-
 drivers/gpio/gpiolib-cdev.c                        |  10 +-
 drivers/gpio/gpiolib-of.c                          |  15 +
 drivers/gpio/gpiolib.c                             | 158 +++++--
 drivers/gpio/gpiolib.h                             |  11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  29 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  50 +-
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   6 +-
 .../gpu/drm/amd/display/dc/link/link_detection.c   |  15 +-
 drivers/gpu/drm/ast/Kconfig                        |   9 +
 drivers/gpu/drm/ast/ast_mm.c                       |  13 +
 drivers/gpu/drm/bridge/nwl-dsi.c                   |   6 +-
 drivers/gpu/drm/bridge/tc358762.c                  |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c              |   4 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          |   2 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |  24 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 drivers/gpu/drm/mediatek/mtk_drm_crtc.c            |  12 +
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   1 -
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   6 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   9 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |   4 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |   3 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   4 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c   |   3 +-
 drivers/gpu/drm/stm/Kconfig                        |   1 +
 drivers/gpu/drm/vc4/vc4_dsi.c                      |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |   6 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c               |  10 +-
 drivers/hwmon/Kconfig                              |   4 +-
 drivers/hwmon/aquacomputer_d5next.c                |   5 +-
 drivers/hwmon/emc2305.c                            |   2 +
 drivers/hwmon/it87.c                               |  55 ++-
 drivers/hwmon/tmp513.c                             |   9 +-
 drivers/hwmon/vexpress-hwmon.c                     |   4 +-
 drivers/i2c/busses/i2c-qcom-geni.c                 |   2 +
 drivers/i2c/busses/i2c-sh_mobile.c                 |   5 +-
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |   5 +-
 drivers/iio/dac/ad5758.c                           |   4 +-
 drivers/iio/light/hid-sensor-als.c                 |  16 +-
 drivers/infiniband/core/nldev.c                    |   5 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.c           |   4 +-
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c         |  73 ++-
 drivers/infiniband/hw/irdma/verbs.c                |   3 +
 drivers/infiniband/hw/mlx4/mr.c                    |   3 +
 drivers/infiniband/hw/mthca/mthca_memfree.c        |   2 +-
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c      |  13 +-
 drivers/input/keyboard/atkbd.c                     |  24 +
 drivers/input/keyboard/matrix_keypad.c             |  10 +-
 drivers/input/keyboard/pinephone-keyboard.c        |  30 +-
 drivers/input/misc/axp20x-pek.c                    |   6 +
 drivers/input/misc/xen-kbdfront.c                  |  23 +-
 drivers/input/mouse/cyapa_gen5.c                   |  33 +-
 drivers/input/rmi4/rmi_driver.c                    |   2 +-
 drivers/input/touchscreen/raydium_i2c_ts.c         |  18 +-
 drivers/input/touchscreen/sx8654.c                 |   7 +-
 drivers/input/touchscreen/wacom_w8001.c            |   2 +-
 drivers/media/pci/intel/ivsc/mei_csi.c             |  15 +-
 drivers/memory/fsl_ifc.c                           |  75 +--
 drivers/memstick/core/memstick.c                   |   2 +-
 drivers/memstick/core/ms_block.c                   |  13 +-
 drivers/memstick/core/mspro_block.c                |   9 +-
 drivers/misc/fastrpc.c                             |  19 +-
 drivers/mmc/core/block.c                           |   1 +
 drivers/mmc/core/card.h                            |   1 +
 drivers/mmc/core/core.c                            |  19 +-
 drivers/mmc/core/quirks.h                          |   9 +
 drivers/mmc/core/sd.c                              |   4 +-
 drivers/mmc/core/sdio_bus.c                        |  24 +-
 drivers/mmc/host/mmci.c                            |   5 +-
 drivers/mmc/host/mmci_stm32_sdmmc.c                |  28 +-
 drivers/mmc/host/sh_mmcif.c                        |  23 +-
 drivers/mmc/host/sunxi-mmc.c                       |   6 +-
 drivers/mtd/chips/cfi_cmdset_0002.c                |  13 +-
 drivers/mtd/nand/spi/core.c                        |   2 +
 drivers/net/amt.c                                  |  46 +-
 drivers/net/bonding/bond_main.c                    |   9 +-
 drivers/net/can/spi/mcp251x.c                      |  36 +-
 drivers/net/can/usb/gs_usb.c                       |   2 +-
 drivers/net/ethernet/amazon/ena/ena_com.c          |   2 +-
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |   1 -
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |   9 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c     |  47 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c   |   3 +
 drivers/net/ethernet/freescale/fec_main.c          |  21 +-
 drivers/net/ethernet/huawei/hinic/hinic_main.c     |   5 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |  28 +-
 drivers/net/ethernet/intel/ice/ice_lag.c           |   5 +-
 .../mellanox/mlx5/core/en_accel/ipsec_offload.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/health.c   |  12 +
 .../net/ethernet/mellanox/mlx5/core/lib/vxlan.c    |  24 +-
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |   1 +
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c     |   3 +
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |   4 +-
 .../net/ethernet/microchip/sparx5/sparx5_fdma.c    |  12 +-
 .../ethernet/microchip/sparx5/sparx5_mactable.c    |   6 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   1 +
 drivers/net/ethernet/via/via-rhine.c               |  12 +
 drivers/net/gtp.c                                  |   5 +
 drivers/net/ipvlan/ipvlan_main.c                   |  12 +-
 drivers/net/phy/bcm-phy-ptp.c                      |   3 +-
 drivers/net/tap.c                                  |   2 +
 drivers/net/team/team_core.c                       |   8 +
 drivers/net/tun.c                                  |   4 +-
 drivers/net/usb/ipheth.c                           |  23 +-
 drivers/net/wireless/ath/ath10k/wmi.c              |   2 +-
 drivers/net/wireless/ath/ath9k/ath9k.h             |   3 -
 drivers/net/wireless/ath/ath9k/beacon.c            |  10 +-
 drivers/net/wireless/ath/ath9k/htc.h               |   2 -
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |  10 +-
 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |   3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |   2 +-
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c        |   2 -
 drivers/nvdimm/namespace_devs.c                    |  11 +-
 drivers/nvme/host/core.c                           |  42 +-
 drivers/nvme/host/fc.c                             |  26 +-
 drivers/nvme/host/nvme.h                           |   4 +-
 drivers/nvme/host/pci.c                            |  15 +-
 drivers/nvme/host/pr.c                             |   4 +-
 drivers/nvme/host/tcp.c                            |   2 +-
 drivers/nvme/host/trace.c                          |   2 +-
 drivers/nvme/target/admin-cmd.c                    |   1 +
 drivers/nvme/target/auth.c                         |  67 +--
 drivers/nvme/target/configfs.c                     |  13 +-
 drivers/nvme/target/zns.c                          |  34 +-
 drivers/nvmem/imx-ocotp-scu.c                      |   7 +
 drivers/nvmem/layouts/onie-tlv.c                   |   9 +-
 drivers/nvmem/sprd-efuse.c                         |  17 +-
 drivers/parisc/eisa.c                              |   2 +-
 drivers/pci/probe.c                                |  26 +-
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c          |   5 +-
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c     |   5 +-
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c       |   4 +-
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c   |   4 +-
 drivers/pinctrl/pinctrl-ocelot.c                   |   4 +-
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  17 +-
 drivers/pinctrl/qcom/pinctrl-sc8180x.c             |   1 +
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c           |  11 +-
 drivers/pmdomain/imx/gpc.c                         |  28 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              |   4 +-
 drivers/pmdomain/renesas/rcar-sysc.c               |   7 +-
 drivers/pmdomain/samsung/exynos-pm-domains.c       |   1 +
 drivers/regulator/tps65132-regulator.c             |   4 +-
 drivers/s390/char/sclp.h                           |  22 +-
 drivers/s390/char/sclp_ocf.c                       |   4 +-
 drivers/s390/char/sclp_tty.c                       |  21 +-
 drivers/scsi/device_handler/scsi_dh_alua.c         |   9 +-
 drivers/scsi/libfc/fc_rport.c                      |   9 +-
 drivers/scsi/mpt3sas/mpt3sas_base.c                |  16 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                 |  18 +-
 drivers/scsi/qla2xxx/qla_dbg.c                     |   2 +-
 drivers/scsi/qla2xxx/qla_fw.h                      |   5 +-
 drivers/scsi/qla2xxx/qla_os.c                      |  74 ++-
 drivers/scsi/scsi_lib.c                            |   7 +-
 drivers/slimbus/messaging.c                        |  10 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |  12 +
 drivers/spi/spi-omap2-mcspi.c                      |   7 +
 drivers/spi/spi-zynqmp-gqspi.c                     |   3 +-
 drivers/target/iscsi/iscsi_target.c                |  14 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |  18 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |   1 +
 drivers/target/iscsi/iscsi_target_login.c          |   1 +
 drivers/target/iscsi/iscsi_target_nego.c           |   4 +-
 drivers/target/target_core_user.c                  |   7 +-
 drivers/tee/optee/notif.c                          |   2 +-
 .../intel/int340x_thermal/int3400_thermal.c        |   3 +-
 drivers/thermal/intel/intel_hfi.c                  |   5 +-
 drivers/thunderbolt/xdomain.c                      |  12 +-
 drivers/tty/serial/rp2.c                           |   4 +-
 drivers/tty/tty_io.c                               |   2 +-
 drivers/ufs/host/ufs-sprd.c                        |   8 +
 drivers/ufs/host/ufshcd-pci.c                      |   4 +-
 drivers/usb/class/cdc-acm.c                        |  24 +-
 drivers/usb/core/hcd.c                             |   4 +-
 drivers/usb/core/quirks.c                          |  40 +-
 drivers/usb/dwc2/gadget.c                          |   4 +-
 drivers/usb/dwc3/core.c                            |   1 +
 drivers/usb/dwc3/gadget.c                          |   2 -
 drivers/usb/dwc3/host.c                            |   4 +
 drivers/usb/gadget/configfs.c                      |   3 +-
 drivers/usb/gadget/function/f_ecm.c                |   8 -
 drivers/usb/gadget/function/f_fs.c                 |  32 +-
 drivers/usb/gadget/function/f_loopback.c           |   7 +-
 drivers/usb/gadget/function/f_midi2.c              |  57 ++-
 drivers/usb/gadget/function/f_ncm.c                |  38 +-
 drivers/usb/gadget/function/f_phonet.c             |   5 +-
 drivers/usb/gadget/function/f_printer.c            |  14 +-
 drivers/usb/gadget/function/f_tcm.c                |   4 +-
 drivers/usb/gadget/function/f_uac2.c               |   6 +-
 drivers/usb/gadget/function/u_audio.c              |  17 +-
 drivers/usb/gadget/function/uvc_configfs.c         |   3 +-
 drivers/usb/gadget/udc/core.c                      |  10 +-
 drivers/usb/gadget/udc/m66592-udc.c                |  10 +-
 drivers/usb/gadget/udc/r8a66597-udc.c              |  12 +
 drivers/usb/gadget/udc/tegra-xudc.c                |   6 +
 drivers/usb/host/pci-quirks.c                      |  22 +-
 drivers/usb/host/xhci-ring.c                       |   6 +-
 drivers/usb/host/xhci.c                            |  20 +-
 drivers/usb/mtu3/mtu3_core.c                       |   5 +-
 drivers/usb/musb/musb_core.c                       |  31 +-
 drivers/usb/musb/musb_dsps.c                       |  11 +
 drivers/usb/phy/phy-gpio-vbus-usb.c                |   8 +
 drivers/usb/serial/f81232.c                        |   3 +
 drivers/usb/serial/mct_u232.c                      |   2 +-
 drivers/usb/storage/unusual_devs.h                 |  19 +
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  31 ++
 drivers/virtio/virtio.c                            |   4 +-
 drivers/watchdog/aspeed_wdt.c                      |   9 +-
 drivers/watchdog/da9063_wdt.c                      |  13 +-
 drivers/watchdog/dw_wdt.c                          |   1 +
 drivers/watchdog/imx2_wdt.c                        |  13 +-
 drivers/watchdog/sbsa_gwdt.c                       |   9 +-
 drivers/watchdog/watchdog_dev.c                    |   3 +
 fs/btrfs/file.c                                    |  24 +-
 fs/btrfs/volumes.c                                 |   1 +
 fs/btrfs/zoned.c                                   |  44 +-
 fs/btrfs/zoned.h                                   |   3 +
 fs/dcache.c                                        |   4 +-
 fs/efivarfs/vars.c                                 |   2 +-
 fs/erofs/super.c                                   |   5 +-
 fs/ext4/dir.c                                      |   2 +-
 fs/ext4/ext4.h                                     |   1 +
 fs/ext4/extents.c                                  |  80 ++--
 fs/ext4/extents_status.c                           |  32 +-
 fs/ext4/fast_commit.c                              |  71 ++-
 fs/ext4/ialloc.c                                   |   7 +-
 fs/ext4/indirect.c                                 |   2 +-
 fs/ext4/inline.c                                   |  14 +-
 fs/ext4/inode.c                                    |  26 +-
 fs/ext4/ioctl.c                                    |   6 +-
 fs/ext4/migrate.c                                  |  40 +-
 fs/ext4/orphan.c                                   |   8 +-
 fs/ext4/page-io.c                                  |   2 +
 fs/ext4/super.c                                    |   3 +-
 fs/ext4/xattr.c                                    |   8 +
 fs/fuse/virtio_fs.c                                |  41 +-
 fs/iomap/buffered-io.c                             |   5 +-
 fs/jbd2/checkpoint.c                               |  10 +-
 fs/jbd2/commit.c                                   |  13 +-
 fs/jbd2/journal.c                                  |  31 +-
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |   9 +
 fs/nfs/delegation.c                                |  13 +-
 fs/nfs/nfs4_fs.h                                   |   1 -
 fs/nfs/nfs4proc.c                                  |  29 +-
 fs/nfs/nfs4state.c                                 |  12 +-
 fs/nfs/super.c                                     |   2 +
 fs/ocfs2/journal.c                                 |   1 +
 fs/pnode.c                                         |  15 +-
 fs/smb/client/cifs_unicode.c                       |   6 +-
 fs/smb/client/cifsacl.c                            |   2 +-
 fs/smb/client/cifsglob.h                           |   3 +
 fs/smb/client/misc.c                               |  13 +-
 fs/smb/client/smb1ops.c                            |  14 +-
 fs/smb/client/smb2ops.c                            |  93 ++--
 fs/smb/client/smb2pdu.c                            |  25 +-
 fs/smb/common/smb2pdu.h                            |   4 +-
 fs/smb/server/mgmt/tree_connect.c                  |   9 +-
 fs/smb/server/misc.c                               |   3 +-
 fs/smb/server/smb2pdu.c                            |  19 +-
 fs/smb/server/smb2pdu.h                            |  12 -
 fs/smb/server/vfs.c                                |   5 +-
 fs/xfs/xfs_bmap_util.c                             |  49 +-
 fs/zonefs/super.c                                  |   6 +-
 include/asm-generic/tlb.h                          |  10 +-
 include/linux/bio.h                                |   2 -
 include/linux/bootconfig.h                         |  24 +
 include/linux/bpf_lsm.h                            |   4 +-
 include/linux/dma-fence.h                          |   6 +-
 include/linux/fs.h                                 |   1 +
 include/linux/gpio/driver.h                        |   5 +
 include/linux/libata.h                             |  71 +--
 include/linux/migrate.h                            |   1 +
 include/linux/netdevice.h                          |  14 +
 include/linux/netlink.h                            |   3 +
 include/linux/nfs_xdr.h                            |   1 -
 include/linux/pci.h                                |   2 +
 include/linux/skbuff.h                             |  15 +-
 include/linux/swap.h                               |   2 +-
 include/linux/trace_events.h                       |   2 +-
 include/linux/user_events.h                        |  18 +-
 include/net/bluetooth/hci.h                        |   2 +
 include/net/dropreason-core.h                      |   6 +
 include/net/inet_connection_sock.h                 |   3 +-
 include/net/ip.h                                   |  12 +-
 include/net/ipv6.h                                 |   4 +
 include/net/netfilter/nf_conntrack_helper.h        |  15 +
 include/net/request_sock.h                         |   2 -
 include/net/tcp.h                                  |  13 +-
 include/net/xfrm.h                                 |  34 +-
 include/sound/soc.h                                |   1 +
 include/target/iscsi/iscsi_target_core.h           |   3 +
 include/trace/stages/init.h                        |   4 +-
 include/uapi/linux/net_dropmon.h                   |   2 +
 include/uapi/linux/pci_regs.h                      |   5 +
 init/main.c                                        |  29 +-
 io_uring/sqpoll.c                                  |   6 +
 ipc/msg.c                                          |  14 +-
 kernel/bpf/bpf_inode_storage.c                     |  40 +-
 kernel/bpf/bpf_lsm.c                               |   2 +
 kernel/bpf/verifier.c                              |  16 +-
 kernel/cgroup/cgroup.c                             |  31 +-
 kernel/cgroup/freezer.c                            |  13 +-
 kernel/events/core.c                               | 109 +++--
 kernel/events/uprobes.c                            |  24 +-
 kernel/fork.c                                      |   8 +-
 kernel/sched/pelt.c                                |   4 +-
 kernel/trace/bpf_trace.c                           |   7 +-
 kernel/trace/ftrace.c                              |  26 +-
 kernel/trace/ring_buffer.c                         |  79 +++-
 kernel/trace/trace.c                               |  27 +-
 kernel/trace/trace.h                               |  19 +-
 kernel/trace/trace_events.c                        |   2 +-
 kernel/trace/trace_events_filter.c                 |  41 +-
 kernel/trace/trace_events_trigger.c                |   5 +-
 kernel/trace/trace_events_user.c                   |   8 +-
 kernel/trace/trace_hwlat.c                         |  41 +-
 kernel/trace/trace_probe.c                         |  11 +-
 kernel/trace/trace_probe.h                         |   1 +
 kernel/trace/trace_probe_tmpl.h                    |  50 +-
 kernel/trace/tracing_map.c                         |   8 +-
 kernel/workqueue.c                                 |  50 +-
 lib/test_maple_tree.c                              | 162 +++++++
 lib/xarray.c                                       |   3 +-
 mm/damon/core.c                                    |   4 +-
 mm/filemap.c                                       |   8 +-
 mm/huge_memory.c                                   |  53 ++-
 mm/internal.h                                      |   2 +
 mm/madvise.c                                       |  64 +--
 mm/memory.c                                        |  11 +-
 mm/migrate.c                                       | 149 +++---
 mm/migrate_device.c                                |  27 ++
 mm/mmu_gather.c                                    |   2 +
 mm/vmscan.c                                        |  12 +-
 net/6lowpan/6lowpan_i.h                            |  13 +-
 net/6lowpan/core.c                                 |   2 +-
 net/batman-adv/send.c                              |   1 +
 net/bluetooth/6lowpan.c                            |  18 +-
 net/bluetooth/hci_conn.c                           |  17 +-
 net/bluetooth/hci_sync.c                           |  29 +-
 net/bluetooth/l2cap_core.c                         |  63 ++-
 net/bluetooth/l2cap_sock.c                         |   4 +-
 net/bluetooth/mgmt.c                               |  19 +-
 net/bluetooth/smp.c                                |  13 +-
 net/bridge/br_mdb.c                                |  29 +-
 net/bridge/br_private.h                            |   1 +
 net/can/bcm.c                                      |  55 ++-
 net/can/isotp.c                                    |  53 ++-
 net/can/j1939/bus.c                                |  34 +-
 net/can/j1939/j1939-priv.h                         |   1 +
 net/can/j1939/transport.c                          |  14 +-
 net/core/dev.c                                     |  16 +-
 net/core/filter.c                                  |  22 +-
 net/core/flow_dissector.c                          |  10 +-
 net/core/gro_cells.c                               |   5 +-
 net/core/request_sock.c                            |  24 -
 net/core/skbuff.c                                  | 268 ++++++++---
 net/core/skmsg.c                                   |  13 +-
 net/core/sock.c                                    |  11 +-
 net/core/sock_map.c                                |   9 +
 net/core/stream.c                                  |   6 +-
 net/dcb/dcbnl.c                                    |   7 +
 net/ieee802154/core.c                              |   2 +
 net/ieee802154/nl802154.c                          |   2 +-
 net/ipv4/fib_trie.c                                |   3 +-
 net/ipv4/fou_core.c                                |   9 +
 net/ipv4/icmp.c                                    |   2 +-
 net/ipv4/inet_connection_sock.c                    |  53 ++-
 net/ipv4/inet_hashtables.c                         |  10 +-
 net/ipv4/inet_timewait_sock.c                      |   5 +-
 net/ipv4/ip_gre.c                                  |   1 +
 net/ipv4/ip_vti.c                                  |   4 +-
 net/ipv4/netfilter.c                               |   2 +-
 net/ipv4/tcp.c                                     |   2 +-
 net/ipv4/tcp_bpf.c                                 |  94 +++-
 net/ipv4/tcp_cong.c                                |   6 +
 net/ipv4/tcp_fastopen.c                            |   2 +-
 net/ipv4/tcp_input.c                               |   5 +-
 net/ipv4/tcp_ipv4.c                                |  22 +-
 net/ipv4/tcp_metrics.c                             |   2 +-
 net/ipv4/tcp_output.c                              |   2 +-
 net/ipv4/tcp_timer.c                               |   3 +-
 net/ipv4/udp.c                                     |   1 +
 net/ipv4/xfrm4_input.c                             |   2 -
 net/ipv6/addrconf.c                                |   6 +-
 net/ipv6/exthdrs_core.c                            |  32 +-
 net/ipv6/icmp.c                                    |   2 +-
 net/ipv6/ip6_fib.c                                 |   3 +
 net/ipv6/ip6_gre.c                                 |   6 +-
 net/ipv6/ip6_input.c                               |   5 +
 net/ipv6/ip6_output.c                              |   3 +
 net/ipv6/ip6_tunnel.c                              |   4 +
 net/ipv6/ip6_vti.c                                 |   4 +-
 net/ipv6/netfilter.c                               |   2 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |  24 +-
 net/ipv6/raw.c                                     |   5 +
 net/ipv6/seg6_local.c                              |   7 +
 net/ipv6/sysctl_net_ipv6.c                         |  49 +-
 net/ipv6/tcp_ipv6.c                                |  28 +-
 net/ipv6/udp.c                                     |   6 +
 net/ipv6/xfrm6_input.c                             |   2 -
 net/l2tp/l2tp_ip6.c                                |   5 +
 net/mac80211/drop.h                                |   1 +
 net/mac80211/iface.c                               |  40 +-
 net/mac80211/rx.c                                  |   6 +
 net/mac80211/tx.c                                  |   7 +
 net/mac802154/iface.c                              |   5 +-
 net/mac802154/rx.c                                 |   4 +-
 net/mac802154/scan.c                               |  41 +-
 net/mptcp/mptcp_diag.c                             |  26 +-
 net/mptcp/options.c                                |   7 +
 net/mptcp/protocol.c                               |  62 ++-
 net/mptcp/protocol.h                               |  18 +-
 net/mptcp/subflow.c                                |   4 +-
 net/netfilter/ipvs/ip_vs_core.c                    |   3 +-
 net/netfilter/ipvs/ip_vs_proto_sctp.c              |   7 +
 net/netfilter/ipvs/ip_vs_proto_tcp.c               |   7 +
 net/netfilter/ipvs/ip_vs_proto_udp.c               |   6 +
 net/netfilter/ipvs/ip_vs_sync.c                    |   9 +-
 net/netfilter/nf_conntrack_expect.c                |  15 +-
 net/netfilter/nf_conntrack_netlink.c               |  36 +-
 net/netfilter/nf_nat_proto.c                       |   2 +-
 net/netfilter/nf_synproxy_core.c                   |  21 +
 net/netlink/af_netlink.c                           |   6 +
 net/netlink/genetlink.c                            |   5 +-
 net/packet/af_packet.c                             |  19 +-
 net/rds/af_rds.c                                   |   4 +-
 net/sched/act_gate.c                               |  34 +-
 net/sctp/chunk.c                                   |   3 +-
 net/sctp/outqueue.c                                |   7 +-
 net/sctp/primitive.c                               |   3 +-
 net/sctp/sm_make_chunk.c                           |   8 +-
 net/sctp/sm_statefuns.c                            |   3 +-
 net/sunrpc/xprtrdma/verbs.c                        |  13 +-
 net/tipc/bcast.c                                   |   3 +-
 net/tipc/monitor.c                                 |  19 +-
 net/tipc/socket.c                                  |   5 +
 net/unix/af_unix.c                                 |   2 +-
 net/vmw_vsock/vsock_bpf.c                          |   1 -
 net/wireless/nl80211.c                             |   3 +
 net/wireless/scan.c                                |  14 +-
 net/wireless/util.c                                |   4 +-
 net/x25/af_x25.c                                   |   2 +-
 net/xdp/xsk.c                                      |   2 +
 net/xfrm/espintcp.c                                |   5 +-
 net/xfrm/xfrm_input.c                              |  27 +-
 net/xfrm/xfrm_interface_core.c                     |   4 +-
 net/xfrm/xfrm_ipcomp.c                             |   2 +-
 net/xfrm/xfrm_policy.c                             | 326 ++++++-------
 net/xfrm/xfrm_state.c                              |  69 ++-
 net/xfrm/xfrm_user.c                               |  45 +-
 scripts/Makefile.extrawarn                         |   1 +
 security/bpf/hooks.c                               |   1 -
 security/keys/encrypted-keys/encrypted.c           |   1 +
 security/keys/gc.c                                 |  13 +
 security/keys/internal.h                           |   2 +
 security/keys/key.c                                | 160 +++++--
 security/keys/keyctl.c                             |   5 +-
 security/keys/process_keys.c                       |  52 +--
 security/keys/trusted-keys/trusted_core.c          |   1 +
 security/safesetid/lsm.c                           |   8 +-
 security/security.c                                |  17 +-
 security/selinux/avc.c                             |  20 +
 security/selinux/hooks.c                           |  99 +++-
 security/selinux/ss/services.c                     |  11 +-
 sound/core/compress_offload.c                      |   4 +-
 sound/core/memalloc.c                              |   8 +-
 sound/core/oss/pcm_oss.c                           |   4 +
 sound/core/pcm_lib.c                               |   2 +
 sound/core/pcm_memory.c                            |   5 +
 sound/core/pcm_native.c                            |  18 +-
 sound/pci/hda/patch_realtek.c                      |   5 +-
 sound/soc/codecs/tas2781-fmwlib.c                  |   4 +-
 sound/soc/codecs/wcd934x.c                         |   6 +
 sound/soc/codecs/wsa881x.c                         |  34 +-
 sound/soc/fsl/fsl_asrc.c                           |   5 +-
 sound/soc/fsl/fsl_easrc.c                          |   5 +-
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c        |  30 +-
 sound/soc/meson/aiu-fifo-i2s.c                     |  15 +-
 sound/soc/meson/aiu-fifo-spdif.c                   |  14 +-
 sound/soc/meson/aiu-fifo.c                         |   3 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |   8 +-
 sound/soc/soc-card.c                               |  14 +-
 sound/soc/soc-component.c                          |  36 +-
 sound/soc/soc-dai.c                                |  18 +-
 sound/soc/soc-link.c                               |  18 +-
 sound/soc/soc-pcm.c                                |  18 +-
 sound/soc/soc-utils.c                              |  26 ++
 sound/usb/mixer.c                                  |  20 +-
 sound/usb/mixer_scarlett.c                         |  16 +-
 sound/usb/usx2y/usbusx2yaudio.c                    |   4 +-
 tools/bootconfig/Makefile                          |   1 +
 tools/bootconfig/main.c                            |  21 +-
 tools/bootconfig/test-bootconfig.sh                |  48 +-
 tools/gpio/gpio-watch.c                            |   2 +-
 tools/perf/arch/x86/util/intel-bts.c               |   1 +
 tools/perf/arch/x86/util/intel-pt.c                |   1 +
 tools/perf/builtin-record.c                        |   2 +-
 tools/perf/pmu-events/jevents.py                   |   2 +-
 tools/perf/util/hist.c                             |   2 +-
 tools/perf/util/mmap.c                             |   4 +-
 tools/testing/selftests/lib.mk                     |   6 +-
 tools/testing/selftests/powerpc/Makefile           |   3 +-
 tools/testing/selftests/powerpc/pmu/Makefile       |  46 +-
 582 files changed, 6491 insertions(+), 3092 deletions(-)


