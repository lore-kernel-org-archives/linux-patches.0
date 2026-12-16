Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432838;
	b=aWLyFvo/huMAqIjx6Tb1XbjY+mAOTcGyMqwFroWuacPwsvDBBwPkYNE9o0hv4SXOeOaN
	 dXWSHUbcYHxUX+NALOOCJZp+d/El+KvdB6y4liPjtZgZONcI0XZBL2UUTorA+3GZWHNuI
	 tM8M+WEpCRjdcaWEQCLq04h3cvO0blTdiHRec+ZKfEeL6jKTpM0yO2BxGyCqlDgmNYsEY
	 SfCTzopYVv2f5rPyvKhluEwBaxItwh4FBFupXcX5nmeVdYmgW6UT2LWAeuXUJAoA+TQym
	 2QaIU4p4Fd9owfw7X3vT0WyP0d/S3JKVkVcjRRAmx/BG2d2pZRNbsyc6XW4HfPhS6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=/44JvshePcqWOXvZQHYlebl8UmkDEaBiAQJKvMyHrWs=;
	b=WHH+iYex55aK0UlrFccXiQAE2wTZQcdXirbcRIFFGbQGj6bSBjdUElUR62iyMop4ob+J
	 NB6G5sRy15q0DSQkD6oDD9QRVkHlqcX/7/+mD0uOZNKdhtFsTlVJ27O0aUGd4RULt8Nrd
	 fIojMwjRCSwQYMX1jzn27zWlZI2RQpvIKsAt9tP9W2VcdrCCWW67hYqDGlwKMw2lJY4ot
	 ohOEFihGloLY1h8IZMuNkzDRWC97Luo7h+EtaiUVD+8gOAlzNRTcNsAzRPsY3GSVTkqLm
	 ihLffG7JoJ1Lgaau85ucL49vsM/GTGCnJSWQqr62tmJMA7ntlTCrHsyK6wDaerwY0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mt3faCYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A913606A31D;
	Wed, 16 Dec 2026 14:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mt3faCYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6EA1F00936;
	Wed, 16 Dec 2026 14:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432838;
	bh=/44JvshePcqWOXvZQHYlebl8UmkDEaBiAQJKvMyHrWs=;
	h=From:To:Cc:Subject:Date;
	b=mt3faCYdrP2Fk9uS8qpcQ4xJM4JsWKVspXrdgQifxAllXeXZIY+fIgGh0cvq5E5g1
	 YZIIxjp+nS6puSctftCzGtdHKwDA8GK3xYG8/5OvAOUNvoMIbZa0QwhLf30wkosZZT
	 WYwlJquC9m7Tahgke0+pVUaWGQ6PGqabbMhk4ItI=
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
Subject: [PATCH 6.1 000/540] 6.1.196-rc1 review
Date: Wed, 16 Dec 2026 15:44:17 +0100
Message-ID: <20261216145245.998752809@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.1.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.1.196-rc1
X-KernelTest-Deadline: 2026-12-18T14:53+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.1.196 release.
There are 540 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.1.196-rc1

Eduard Zingerman <eddyz87@gmail.com>
    bpf: Simplify sanitize_err() signature

ZhangGuoDong <zhangguodong@kylinos.cn>
    smb: client: fix file name conversion on big-endian systems

Zhenwen Liang <zhenwenliang@google.com>
    smb: client: use clear_and_wake_up_bit() for the inode flag bits

Elkin Cruz <elkin@google.com>
    smb: client: unlock reconnect_mutex before putting session on terminate

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    smb: client: fix shift of SID authority[0] in sid_to_key_str()

koraynilay <koray.fra@gmail.com>
    ksmbd: fix negative timestamps being saved to disk

Petr Vaganov <petrvaganoff@gmail.com>
    selinux: fix uninit-value in selinux_socket_connect_helper()

Christian Göttsche <cgzones@googlemail.com>
    selinux: restore the context string on -ESTALE retry

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: keep an orphan while it can send its data

Jay Hilton <jahilton@janestreet.com>
    perf/core: Use the elapsed period for frequency-mode period adjustment

Phat Dinh <phatdt1116@gmail.com>
    perf/core: Fix UAF from remove_on_exec with perf_event_open()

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

Ethan Nelson-Moore <enelsonmoore@gmail.com>
    watchdog: it87_wdt: remove documentation references to removed module parameters

Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
    watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled

Lee Jones <lee@kernel.org>
    watchdog: da9063: Stop ping worker on system suspend

Liu Chao <liuc63@xiaopeng.com>
    watchdog: aspeed: bound the timeout before programming the reload value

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

Sanman Pradhan <psanman@juniper.net>
    nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Guixin Liu <kanie@linux.alibaba.com>
    nvme: trace the Set Features Save bit from the right position

Guixin Liu <kanie@linux.alibaba.com>
    nvme: guard nvme_strlen() against all-space strings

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

Mateusz Nowicki <mateusz.nowicki@posteo.net>
    mmc: mmci: do not count a data CRC error as a complete transfer

Xiaolei Wang <wangxiaolei01@kaihong.com>
    mmc: core: use GFP_NOIO for SD cache flush buffers

Michael Haener <michael.haener@siemens.com>
    mmc: core: saturate erase timeout instead of overflowing

Zhu Ling <zhuling2709@phytium.com.cn>
    mmc: core: Mark the end of a truncated scatterlist

Ho Jie Feng <hjf3108@gmail.com>
    memstick: ms_block: don't erase the old block of an unmapped LBA

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    memstick: ms_block: Fix potential block buffer leak

Thomas Fourier <fourier.thomas@gmail.com>
    memstick: ms_block: fix double free in msb_ftl_initialize() error path

Ho Jie Feng <hjf3108@gmail.com>
    memstick: mspro_block: don't hand a finished request back to the host

Changyul Lee <lcy8047@gmail.com>
    memstick: core: Remove the host ID after device_del()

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

Lee Jones <lee@kernel.org>
    Input: pinephone-keyboard - request IRQ before registering input device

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

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    sctp: validate cookie AUTH state before use

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_easrc: fix lock leak in release_context()

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe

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

Amir Hosseini <me@amir.fyi>
    tcp: avoid table_perturb overflow on single node hosts

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tap: clear the socket file pointer on release to fix a struct file UAF

Petr Vaganov <petrvaganoff@gmail.com>
    mac802154: fix uninit-value in ieee802154_header_create()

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

Gabor Juhos <j4g8y7@gmail.com>
    mtd: spinand: set request type explicitly in spinand_{is,mark}bad() functions

JaeGwon Go <ceo@logictree.app>
    thunderbolt: Send header-only XDomain properties changed response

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

Yaohan Li <shunsheng1218@gmail.com>
    usb: gadget: u_audio: call period elapsed under the stream lock

Kyle Farrell <kaf@nwlink.com>
    usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame

Alexey Charkov <alchark@flipper.net>
    usb: gadget: udc: Clear a pending connection when starting the UDC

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

Changyul Lee <lcy8047@gmail.com>
    drm/amdkfd: lock event_mutex while counting events for CRIU

Zhu Lingshan <lingshan.zhu@amd.com>
    drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>
    drm/amdgpu: wait for queued user submissions at suspend

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: reject userptr BOs at address 0

Philipp Stanner <phasta@kernel.org>
    drm/amdgpu: Fix timestamp misordering

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    drm/amdgpu: Fix potential stale ACP domain on initialization failure

Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
    drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Heikki Krogerus <heikki.krogerus@linux.intel.com>
    usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on subflows falling back at the handshake

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't leak an orphan when the PM closes its last subflow

Carlos Maiolino <cem@kernel.org>
    xfs: force all shared extent swap to use rmap shared path

Chris Mason <mason@kernel.org>
    bpf: Destroy inode storage after an RCU grace period

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    gpio: avoid undersized array bitmap in get fastpath

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Mani Tofigh <mt4022@columbia.edu>
    net: don't leave napi->timer queued when deleting a napi

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: use scnprintf() in the passthru device_path show

Liu Ying <victor.liu@nxp.com>
    drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Nikolay Aleksandrov <razor@blackwall.org>
    net: keep skbs that carry a socket out of gro_cells gro

Anil Kaushik <anilkaushikwireless@gmail.com>
    genetlink: Reject joining multicast groups no family owns

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: skip walkers of other tables when a route leaves the tree

Fengnan Chang <changfengnan@bytedance.com>
    iomap: disable I/O polling when direct I/O must wait

Florian Westphal <fw@strlen.de>
    netfilter: conntrack: limit master chain depth

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: sifive: Unregister the GPIO chip on unbind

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

Filipe Manana <fdmanana@suse.com>
    btrfs: fix return value to report partial success for direct IO writes

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: finish the zones of a relocated block group

Andrey Misiurov <amisiurov@cloudlinux.com>
    ieee802154: keep the original error after a netns rollback

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate a PA sync nobody accepts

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

William A. Kennington III <william@wkennington.com>
    USB: cdc-acm: refuse writes after disconnect

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when splicing from sockets

Michal Luczaj <mhal@rbox.co>
    net: splice: Drop unused @pipe

Daniel Wade <danjwade95@gmail.com>
    mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Mario Limonciello <mario.limonciello@amd.com>
    PCI: Cache bridge firmware secondary bus number

Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
    PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Bjorn Helgaas <bhelgaas@google.com>
    PCI: Log bridge info when first enumerating bridge

Bjorn Helgaas <bhelgaas@google.com>
    PCI: Log bridge windows conditionally

Bjorn Helgaas <bhelgaas@google.com>
    PCI: Supply bridge device, not secondary bus, to read window details

Bjorn Helgaas <bhelgaas@google.com>
    PCI: Move pci_read_bridge_windows() below individual window accessors

Sean Christopherson <seanjc@google.com>
    x86/fpu: Ensure guest FPU is resident in hardware when updating actual XFD MSR

Rick Edgecombe <rick.p.edgecombe@intel.com>
    x86/fpu: Add helper for modifying xstate

Sean Christopherson <seanjc@google.com>
    x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't in-use

Sean Christopherson <seanjc@google.com>
    x86/fpu: Bail early from guest XFD update if XFD isn't supported

Sean Christopherson <seanjc@google.com>
    KVM: Invalidate all GFN=>PFN caches when VM and/or its process is dying

Sean Christopherson <seanjc@google.com>
    KVM: Set mn_active_invalidate_count when the VM's mm is released

Sean Christopherson <seanjc@google.com>
    KVM: WARN if there are in-flight memslot updates when a VM's process exits

Sean Christopherson <seanjc@google.com>
    KVM: WARN if there are dangling MMU invalidations at VM destruction

Sean Christopherson <seanjc@google.com>
    KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()

Sean Christopherson <seanjc@google.com>
    KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel

Paolo Bonzini <pbonzini@redhat.com>
    KVM: x86/xen: Fix SRCU/RCU usage in readers of evtchn_ports

David Woodhouse <dwmw@amazon.co.uk>
    KVM: x86/xen: Compatibility fixes for shared runstate area

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield

Kyle Zeng <kylebot@openai.com>
    KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding

Sean Christopherson <seanjc@google.com>
    KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC

Sean Christopherson <seanjc@google.com>
    KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps

Sean Christopherson <seanjc@google.com>
    KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied

Haipeng Lin <jimmie.lin@gmail.com>
    pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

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

Philipp Stanner <phasta@kernel.org>
    dma-buf: dma-fence: Fix timestamp misordering

zhangchujun <zhangchujun@cmss.chinamobile.com>
    efivarfs: fix off-by-one in efivar_validate() variable name matching

Ard Biesheuvel <ardb@kernel.org>
    efi: efivars: Don't dereference NULL __efivars in efivar_lock()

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
    can: bcm: copy the CAN frames outside of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state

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

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when initializing inode tables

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

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: test emptying tree while RCU reading

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: fix rcu reader NULL dereference after the tree is emptied

Liam R. Howlett (Google) <liam@infradead.org>
    Revert "maple_tree: fix 32 bit mas_next testing"

Haotian Zhang <vulab@iscas.ac.cn>
    ALSA: ice1712: Fix the card leak at probe error with the auto-cleanup

Carolina Jubran <cjubran@nvidia.com>
    net/mlx5e: Avoid WARN_ON when configuring MQPRIO with HTB offload enabled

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

Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
    ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
    ASoC: mediatek: merge DAI call back functions into ops

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Michael Walle <michael@walle.cc>
    regmap: add regmap_might_sleep()

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: use a raw spinlock for the GPIO regmap

Kalpesh Solanki <skalpesh942@gmail.com>
    bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave

Gu Bin <gubin@cmss.chinamobile.com>
    tools: gpio: gpio-watch: do not clobber errno on read error

Xin Long <lucien.xin@gmail.com>
    sctp: validate SACK pull length against chunk length, not skb length

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    team: validate the length of U32 and S32 option data

Alison Schofield <alison.schofield@intel.com>
    cxl/region: Reject a repeat write of an endpoint decoder to targetN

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

Bo Cao <treebacker@foxmail.com>
    bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Amir Abudubai <amirabudubai@gmail.com>
    Bluetooth: L2CAP: Fix size check for receive buffer space

Chun-Yi Lee <jlee@suse.com>
    Bluetooth: SMP: Fail if local and remote public key X coords match

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Remove an advertising set by its handle

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Set random address on the set's handle

Sasha Levin <sashal@kernel.org>
    selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule

Michael Ellerman <mpe@ellerman.id.au>
    selftests/powerpc: Convert pmu Makefile to for loop style

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: vhci: Serialize packet reception with device creation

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
    RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Do not treat CQ error notification as a command completion

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Update HW interface headers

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
    drm/i915/guc: Range check GuC-provided engine class and instance

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5/lan969x: don't report host FDB entries to the bridge

James Clark <jjc@jclark.com>
    net: stmmac: xgmac: fix disabling flexible PPS output

James Sawyer <james@jamessawyer.co.uk>
    ipv4: do not trust ICMP-locked PMTU while forwarding

Kyuwon Cho <kyuwoncho18@gmail.com>
    gtp: don't account echo responses to the ingress device

Pablo Neira Ayuso <pablo@netfilter.org>
    gtp: prepare for IPv6 support

Breno Leitao <leitao@debian.org>
    net: gtp: Move net_device assigned in setup

Breno Leitao <leitao@debian.org>
    net: gtp: Leverage core stats allocator

Suyuan Wang <stevewong@hust.edu.cn>
    i2c: sh_mobile: Disable runtime PM on probe failure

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

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Skip active TFO blackhole detection for passive sockets.

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Acknowledge the NQ before completing NAPI

Jakub Kicinski <kuba@kernel.org>
    bnxt: don't handle XDP in netpoll

Jakub Kicinski <kuba@kernel.org>
    bnxt: use READ_ONCE/WRITE_ONCE for ring indexes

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

Jinke Han <jinkehan@didiglobal.com>
    x86/kprobes: Fix boundary check in insn_jump_into_range()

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

Frank Sorenson <sorenson@redhat.com>
    smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2

Eric Dumazet <edumazet@google.com>
    ipv6: fix potential UAF caused by ip6_forward_proxy_check()

ZhaoJinming <zhaojinming@uniontech.com>
    Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Chao Yu <chao@kernel.org>
    f2fs: fix to avoid NULL pointer dereference in f2fs_issue_flush()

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

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Kees Cook <keescook@chromium.org>
    overflow: Allow non-type arg to type_max() and type_min()

Steven Rostedt <rostedt@goodmis.org>
    tracing/probes: Zero out faulted dereferenced fields

Josef Bacik <josef@toxicpanda.com>
    usb: typec: anx7411: zero on-stack alt mode descriptors

Fabrice Gasnier <fabrice.gasnier@foss.st.com>
    usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

Yao Zi <me@ziyao.cc>
    pmdomain: rockchip: Only put clocks that have been successfully obtained

Yige Jiang <yigejiang86@gmail.com>
    virtio: Release the OF node when unregistering the device

Sewook Seo <sewookseo@google.com>
    xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Cosmin Ratiu <cratiu@nvidia.com>
    xfrm: Don't clobber inner headers when already set

Luxiao Xu <rakukuip@gmail.com>
    netfilter: bridge: detach conntrack template on invalid IP frames

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Hold file reference in splice buffer_ref

Nhat Tran <nhat.tranminhk2@gmail.com>
    watchdog: core: Don't report time left for a stopped watchdog

Dominik Maier <dmnk@google.com>
    mptcp: gate diag sequence counters on CAP_NET_ADMIN

Atish Patra <atishp@meta.com>
    x86/entry: Make SafeRET robust also against NMIs

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    scsi: target: iscsi: Run the Time2Retain handler in process context

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Roll back partial protocol table registration

Huan Yang <link@vivo.com>
    udmabuf: change folios array from kmalloc to kvmalloc

Xu Yang <xu.yang_2@nxp.com>
    usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data

Chris Mason <mason@kernel.org>
    mptcp: drain the queues of a listen() that fails

Nicolas Brainez <nicolas@brainez.net>
    efistub/x86: Fix the size type of the Apple properties protocol

Jia Jia <physicalmtea@gmail.com>
    vduse: validate virtqueue alignment

Trond Myklebust <trond.myklebust@hammerspace.com>
    NFSv4: nfs4_do_open() is incorrectly triggering state recovery

Kyle Zeng <kylebot@openai.com>
    netlink: reset skb headers before unicast and multicast filtering

Sabrina Dubroca <sd@queasysnail.net>
    xfrm: xfrm_alloc_spi shouldn't use 0 as SPI

Ard Biesheuvel <ardb@kernel.org>
    arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h

Ard Biesheuvel <ardb@kernel.org>
    xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Eric Dumazet <edumazet@google.com>
    bonding: prevent potential infinite loop in bond_header_parse()

Cássio Gabriel <cassiogabrielcontato@gmail.com>
    ALSA: pcm: oss: Fix setup list UAF on proc write error

Qu Wenruo <wqu@suse.com>
    btrfs: ensure no dirty metadata is written back for an fs with errors

Emmanuel Grumbach <emmanuel.grumbach@intel.com>
    wifi: iwlwifi: mvm: validate sta_id in BA window status notif

David Laight <david.laight.linux@gmail.com>
    tipc: Dont send random pad bytes in RESET/ACTIVATE messages

FAN YE <fy15309206903@gmail.com>
    btrfs: zstd: fix lost wakeup when waiting for a workspace

Yongpeng Yang <yangyongpeng@xiaomi.com>
    f2fs: fix incorrect FI_NO_EXTENT handling in __destroy_extent_node()

Hungyu Lin <dennylin0707@gmail.com>
    block: fix discard alignment for non-power-of-two granularities

Vineet Gupta <vineet.gupta@linux.dev>
    kbuild: move gcc's -Wconstant-logical-operand to W=2

Wentao Guan <guanwentao@uniontech.com>
    inet: reject unhashed sockets during timewait purge

Christian Brauner <brauner@kernel.org>
    ipv4: use check_net()

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: use NOFS when allocating while splitting folios

Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
    mm: use PFN_PHYS() in phys_mem_access_prot()

David Hildenbrand (Arm) <david@kernel.org>
    mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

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

Josef Bacik <josef@toxicpanda.com>
    mptcp: pm: don't let listeners pin their netns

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

Willem de Bruijn <willemb@google.com>
    net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

Henry Martin <bsdhenrymartin@gmail.com>
    net: initialize sk_peer_lock in cloned sockets

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: bound zone append to BIO_MAX_VECS segments

Andrew Morton <akpm@linux-foundation.org>
    ocfs2: unregister the JBD2 shrinker before journal shutdown

Josef Bacik <josef@toxicpanda.com>
    hugetlbfs: fix unmapping folios from private VMAs

David Hildenbrand (Arm) <david@kernel.org>
    mm/hugetlb: fix mremap() racing with page migration

Dietrich Heise <dietrich.heise@rnd.de>
    btrfs: fix NULL pointer dereference in btrfs_read_merkle_tree_page()


-------------

Diffstat:

 Documentation/networking/ip-sysctl.rst             |    2 +-
 Documentation/security/keys/core.rst               |    7 +-
 Documentation/watchdog/watchdog-parameters.rst     |    7 -
 Makefile                                           |    4 +-
 arch/arm64/boot/dts/nvidia/tegra194.dtsi           |    3 +
 arch/arm64/include/asm/neon-intrinsics.h           |   24 +-
 arch/arm64/lib/Makefile                            |    3 +-
 arch/arm64/lib/xor-neon-init.c                     |   40 +
 arch/arm64/lib/xor-neon.c                          |   40 +-
 arch/arm64/lib/xor-neon.h                          |   37 +
 arch/arm64/mm/proc.S                               |    1 +
 arch/parisc/boot/compressed/vmlinux.lds.S          |    3 +
 arch/parisc/include/asm/uaccess.h                  |    5 +-
 arch/parisc/kernel/smp.c                           |   11 +-
 arch/parisc/kernel/unwind.c                        |   17 +
 arch/x86/entry/entry_64.S                          |    8 +-
 arch/x86/include/asm/fpu/api.h                     |    9 +
 arch/x86/include/asm/kvm_host.h                    |    1 +
 arch/x86/include/asm/nospec-branch.h               |   65 +-
 arch/x86/kernel/cpu/bugs.c                         |   39 -
 arch/x86/kernel/cpu/hygon.c                        |   27 +
 arch/x86/kernel/fpu/core.c                         |   55 +-
 arch/x86/kernel/kprobes/opt.c                      |    2 +-
 arch/x86/kvm/lapic.c                               |   79 +-
 arch/x86/kvm/mmu/mmu.c                             |   48 +-
 arch/x86/kvm/xen.c                                 |  458 +-
 arch/x86/kvm/xen.h                                 |    6 +-
 arch/x86/lib/retpoline.S                           |   65 +-
 block/blk-lib.c                                    |   28 +-
 drivers/ata/libata-core.c                          |    2 +
 drivers/base/regmap/regmap.c                       |   13 +
 drivers/bluetooth/hci_h4.c                         |    5 +
 drivers/bluetooth/hci_mrvl.c                       |   14 -
 drivers/bluetooth/hci_serdev.c                     |   46 +-
 drivers/bluetooth/hci_vhci.c                       |    3 +
 drivers/char/mem.c                                 |    2 +-
 drivers/clk/samsung/clk-exynos-audss.c             |   33 +-
 drivers/clk/samsung/clk-exynos5-subcmu.c           |    2 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |   10 +-
 drivers/cxl/core/region.c                          |    3 -
 drivers/dma-buf/dma-fence.c                        |    9 +
 drivers/dma-buf/udmabuf.c                          |    8 +-
 drivers/firewire/net.c                             |    5 +-
 drivers/firmware/arm_scmi/bus.c                    |   31 +-
 drivers/firmware/efi/libstub/efistub.h             |    8 +-
 drivers/firmware/efi/libstub/x86-stub.c            |    6 +-
 drivers/firmware/efi/vars.c                        |    4 +-
 drivers/gpio/gpio-davinci.c                        |    9 +-
 drivers/gpio/gpio-mmio.c                           |    4 +-
 drivers/gpio/gpio-mvebu.c                          |  192 +-
 drivers/gpio/gpio-mxc.c                            |    9 +-
 drivers/gpio/gpio-omap.c                           |   18 +-
 drivers/gpio/gpio-pca953x.c                        |   21 +-
 drivers/gpio/gpio-pxa.c                            |   26 +-
 drivers/gpio/gpio-sifive.c                         |    2 +-
 drivers/gpio/gpio-tps6586x.c                       |    3 +-
 drivers/gpio/gpio-twl6040.c                        |    3 +-
 drivers/gpio/gpiolib-cdev.c                        |   10 +-
 drivers/gpio/gpiolib.c                             |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   29 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |    2 +
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |   23 +-
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |    6 +-
 drivers/gpu/drm/bridge/nwl-dsi.c                   |    6 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |    4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          |    2 +-
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |   12 +-
 drivers/gpu/drm/mediatek/mtk_drm_crtc.c            |   12 +
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |    1 -
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |    6 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |    9 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |    4 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |    3 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |    1 +
 drivers/gpu/drm/stm/Kconfig                        |    1 +
 drivers/gpu/drm/vc4/vc4_dsi.c                      |    7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c               |   10 +-
 drivers/hwmon/Kconfig                              |    4 +-
 drivers/hwmon/emc2305.c                            |    2 +
 drivers/hwmon/it87.c                               |   43 +-
 drivers/hwmon/tmp513.c                             |    9 +-
 drivers/hwmon/vexpress-hwmon.c                     |    4 +-
 drivers/i2c/busses/i2c-qcom-geni.c                 |    2 +
 drivers/i2c/busses/i2c-sh_mobile.c                 |    5 +-
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |    5 +-
 drivers/iio/dac/ad5758.c                           |    4 +-
 drivers/iio/light/hid-sensor-als.c                 |   16 +-
 drivers/infiniband/core/nldev.c                    |    5 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.c           |    2 +-
 drivers/infiniband/hw/bnxt_re/qplib_fp.c           |    2 +-
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c         |    8 +
 drivers/infiniband/hw/bnxt_re/roce_hsi.h           | 7155 ++++++++++++--------
 drivers/infiniband/hw/mlx4/mr.c                    |    3 +
 drivers/infiniband/hw/mthca/mthca_memfree.c        |    2 +-
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c      |   13 +-
 drivers/input/keyboard/atkbd.c                     |   24 +
 drivers/input/keyboard/matrix_keypad.c             |   10 +-
 drivers/input/keyboard/pinephone-keyboard.c        |   12 +-
 drivers/input/misc/axp20x-pek.c                    |    6 +
 drivers/input/misc/xen-kbdfront.c                  |   23 +-
 drivers/input/mouse/cyapa_gen5.c                   |   33 +-
 drivers/input/rmi4/rmi_driver.c                    |    2 +-
 drivers/input/touchscreen/sx8654.c                 |    7 +-
 drivers/input/touchscreen/wacom_w8001.c            |    2 +-
 drivers/memory/fsl_ifc.c                           |   75 +-
 drivers/memstick/core/memstick.c                   |    2 +-
 drivers/memstick/core/ms_block.c                   |   13 +-
 drivers/memstick/core/mspro_block.c                |    2 +
 drivers/misc/fastrpc.c                             |    7 +
 drivers/mmc/core/block.c                           |    1 +
 drivers/mmc/core/core.c                            |   19 +-
 drivers/mmc/core/sd.c                              |    4 +-
 drivers/mmc/core/sdio_bus.c                        |   24 +-
 drivers/mmc/host/mmci.c                            |    5 +-
 drivers/mmc/host/sh_mmcif.c                        |   23 +-
 drivers/mmc/host/sunxi-mmc.c                       |    6 +-
 drivers/mtd/chips/cfi_cmdset_0002.c                |   13 +-
 drivers/mtd/nand/spi/core.c                        |    2 +
 drivers/net/amt.c                                  |   46 +-
 drivers/net/bonding/bond_main.c                    |   15 +-
 drivers/net/can/spi/mcp251x.c                      |   36 +-
 drivers/net/ethernet/amazon/ena/ena_com.c          |    2 +-
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |    1 -
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |   41 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.h          |   11 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_hsi.h      |   81 +
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c     |   47 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.c      |   14 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt_xdp.h      |    2 +-
 drivers/net/ethernet/freescale/fec_main.c          |   21 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |    7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |    8 +-
 .../net/ethernet/mellanox/mlx5/core/lib/vxlan.c    |   24 +-
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c     |    3 +
 .../net/ethernet/microchip/sparx5/sparx5_fdma.c    |   12 +-
 .../ethernet/microchip/sparx5/sparx5_mactable.c    |    6 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |    1 +
 drivers/net/ethernet/via/via-rhine.c               |   12 +
 drivers/net/gtp.c                                  |  171 +-
 drivers/net/ipvlan/ipvlan_main.c                   |   12 +-
 drivers/net/phy/bcm-phy-ptp.c                      |    3 +-
 drivers/net/tap.c                                  |    2 +
 drivers/net/team/team.c                            |   14 +-
 drivers/net/tun.c                                  |    4 +-
 drivers/net/wireless/ath/ath10k/wmi.c              |    2 +-
 drivers/net/wireless/ath/ath9k/ath9k.h             |    3 -
 drivers/net/wireless/ath/ath9k/beacon.c            |   10 +-
 drivers/net/wireless/ath/ath9k/htc.h               |    2 -
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |   10 +-
 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |    3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |    2 +-
 drivers/net/wireless/cisco/airo.c                  |    3 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c        |    6 +
 drivers/net/wireless/intersil/hostap/hostap_main.c |    1 +
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c        |    2 -
 drivers/nvdimm/namespace_devs.c                    |   11 +-
 drivers/nvme/host/fc.c                             |   26 +-
 drivers/nvme/host/nvme.h                           |    2 +-
 drivers/nvme/host/pci.c                            |   15 +-
 drivers/nvme/host/tcp.c                            |    2 +-
 drivers/nvme/host/trace.c                          |    2 +-
 drivers/nvme/target/admin-cmd.c                    |    1 +
 drivers/nvme/target/auth.c                         |   67 +-
 drivers/nvme/target/configfs.c                     |   13 +-
 drivers/nvme/target/zns.c                          |   13 +-
 drivers/nvmem/sprd-efuse.c                         |   17 +-
 drivers/parisc/eisa.c                              |    2 +-
 drivers/pci/probe.c                                |  172 +-
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c          |    5 +-
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c     |    5 +-
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c       |    4 +-
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c   |    4 +-
 drivers/pinctrl/pinctrl-ocelot.c                   |    4 +-
 drivers/pinctrl/qcom/pinctrl-sc8180x.c             |    1 +
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c           |   11 +-
 drivers/regulator/tps65132-regulator.c             |    4 +-
 drivers/s390/char/sclp.h                           |   22 +-
 drivers/s390/char/sclp_ocf.c                       |    4 +-
 drivers/s390/char/sclp_tty.c                       |   21 +-
 drivers/scsi/libfc/fc_rport.c                      |    9 +-
 drivers/scsi/mpt3sas/mpt3sas_base.c                |   16 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                 |   18 +-
 drivers/scsi/qla2xxx/qla_dbg.c                     |    2 +-
 drivers/scsi/qla2xxx/qla_fw.h                      |    5 +-
 drivers/scsi/qla2xxx/qla_os.c                      |   74 +-
 drivers/scsi/scsi_lib.c                            |    7 +-
 drivers/slimbus/messaging.c                        |   10 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |   12 +
 drivers/soc/rockchip/pm_domains.c                  |    2 +-
 drivers/spi/spi-zynqmp-gqspi.c                     |    3 +-
 drivers/target/iscsi/iscsi_target.c                |   14 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |   18 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |    1 +
 drivers/target/iscsi/iscsi_target_login.c          |    1 +
 drivers/target/iscsi/iscsi_target_nego.c           |    4 +-
 drivers/target/target_core_user.c                  |    7 +-
 drivers/tee/optee/notif.c                          |    2 +-
 .../intel/int340x_thermal/int3400_thermal.c        |    3 +-
 drivers/thermal/intel/intel_hfi.c                  |    5 +-
 drivers/thunderbolt/xdomain.c                      |    4 +-
 drivers/tty/serial/rp2.c                           |    4 +-
 drivers/tty/tty_io.c                               |    2 +-
 drivers/ufs/host/ufshcd-pci.c                      |    4 +-
 drivers/usb/cdns3/cdns3-imx.c                      |   10 +
 drivers/usb/class/cdc-acm.c                        |   24 +-
 drivers/usb/core/hcd.c                             |    4 +-
 drivers/usb/core/quirks.c                          |   40 +-
 drivers/usb/dwc2/gadget.c                          |    4 +-
 drivers/usb/dwc3/core.c                            |    1 +
 drivers/usb/dwc3/gadget.c                          |    2 -
 drivers/usb/dwc3/host.c                            |    4 +
 drivers/usb/gadget/configfs.c                      |    3 +-
 drivers/usb/gadget/function/f_ecm.c                |    8 -
 drivers/usb/gadget/function/f_fs.c                 |   32 +-
 drivers/usb/gadget/function/f_loopback.c           |    7 +-
 drivers/usb/gadget/function/f_ncm.c                |   38 +-
 drivers/usb/gadget/function/f_phonet.c             |    5 +-
 drivers/usb/gadget/function/f_printer.c            |   14 +-
 drivers/usb/gadget/function/f_tcm.c                |    4 +-
 drivers/usb/gadget/function/f_uac2.c               |    6 +-
 drivers/usb/gadget/function/u_audio.c              |   17 +-
 drivers/usb/gadget/udc/core.c                      |   10 +-
 drivers/usb/gadget/udc/r8a66597-udc.c              |   12 +
 drivers/usb/host/pci-quirks.c                      |   22 +-
 drivers/usb/host/xhci-ring.c                       |    6 +-
 drivers/usb/host/xhci.c                            |   20 +-
 drivers/usb/mtu3/mtu3_core.c                       |    5 +-
 drivers/usb/musb/musb_core.c                       |   31 +-
 drivers/usb/musb/musb_dsps.c                       |   11 +
 drivers/usb/phy/phy-gpio-vbus-usb.c                |    8 +
 drivers/usb/serial/f81232.c                        |    3 +
 drivers/usb/serial/mct_u232.c                      |    2 +-
 drivers/usb/storage/unusual_devs.h                 |   19 +
 drivers/usb/typec/anx7411.c                        |    2 +-
 drivers/usb/typec/class.c                          |    2 +-
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |   31 +
 drivers/vdpa/vdpa_user/vduse_dev.c                 |    4 +-
 drivers/virtio/virtio.c                            |    4 +-
 drivers/watchdog/aspeed_wdt.c                      |    3 +-
 drivers/watchdog/da9063_wdt.c                      |   13 +-
 drivers/watchdog/imx2_wdt.c                        |   13 +-
 drivers/watchdog/watchdog_dev.c                    |    3 +
 fs/btrfs/disk-io.c                                 |    9 +
 fs/btrfs/file.c                                    |   24 +-
 fs/btrfs/verity.c                                  |    2 +-
 fs/btrfs/volumes.c                                 |    1 +
 fs/btrfs/zoned.c                                   |   34 +
 fs/btrfs/zoned.h                                   |    3 +
 fs/btrfs/zstd.c                                    |   11 +-
 fs/dcache.c                                        |    4 +-
 fs/efivarfs/vars.c                                 |    2 +-
 fs/ext4/dir.c                                      |    2 +-
 fs/ext4/ext4.h                                     |    1 +
 fs/ext4/extents.c                                  |   15 +-
 fs/ext4/extents_status.c                           |   32 +-
 fs/ext4/fast_commit.c                              |   33 +-
 fs/ext4/ialloc.c                                   |    7 +-
 fs/ext4/indirect.c                                 |    2 +-
 fs/ext4/inline.c                                   |   14 +-
 fs/ext4/inode.c                                    |   17 +-
 fs/ext4/ioctl.c                                    |    6 +-
 fs/ext4/migrate.c                                  |   37 +-
 fs/ext4/orphan.c                                   |    8 +-
 fs/ext4/super.c                                    |    3 +-
 fs/ext4/xattr.c                                    |    8 +
 fs/f2fs/extent_cache.c                             |   19 +-
 fs/f2fs/segment.c                                  |   11 +-
 fs/fuse/virtio_fs.c                                |   41 +-
 fs/hugetlbfs/inode.c                               |   10 +
 fs/iomap/direct-io.c                               |    3 +
 fs/jbd2/checkpoint.c                               |   10 +-
 fs/jbd2/commit.c                                   |   13 +-
 fs/jbd2/journal.c                                  |   31 +-
 fs/namei.c                                         |    4 +-
 fs/nfs/delegation.c                                |    4 -
 fs/nfs/nfs4_fs.h                                   |    1 -
 fs/nfs/nfs4proc.c                                  |    7 +-
 fs/nfs/nfs4state.c                                 |   12 +-
 fs/nfs/super.c                                     |    2 +
 fs/ocfs2/journal.c                                 |    1 +
 fs/pnode.c                                         |   17 +-
 fs/smb/client/cifs_unicode.c                       |    6 +-
 fs/smb/client/cifsacl.c                            |    2 +-
 fs/smb/client/misc.c                               |   11 +-
 fs/smb/client/smb1ops.c                            |   14 +-
 fs/smb/client/smb2pdu.c                            |    2 +-
 fs/smb/server/misc.c                               |    3 +-
 fs/xfs/xfs_bmap_util.c                             |   49 +-
 include/asm-generic/tlb.h                          |    2 +
 include/linux/bootconfig.h                         |   24 +
 include/linux/bpf_lsm.h                            |    4 +-
 include/linux/dma-fence.h                          |    6 +-
 include/linux/etherdevice.h                        |    3 +-
 include/linux/fs.h                                 |    1 +
 include/linux/hugetlb.h                            |    1 +
 include/linux/if_ether.h                           |    3 +-
 include/linux/migrate.h                            |    1 +
 include/linux/netdevice.h                          |   52 +-
 include/linux/netlink.h                            |    3 +
 include/linux/overflow.h                           |   12 +-
 include/linux/pci.h                                |    2 +
 include/linux/regmap.h                             |    7 +
 include/linux/trace_events.h                       |    2 +-
 include/net/bluetooth/hci.h                        |    2 +
 include/net/bluetooth/hci_sync.h                   |    2 +
 include/net/inet_connection_sock.h                 |    3 +-
 include/net/ip.h                                   |   12 +-
 include/net/netfilter/nf_conntrack_helper.h        |   15 +
 include/net/pkt_cls.h                              |    1 +
 include/net/request_sock.h                         |    2 -
 include/net/sctp/auth.h                            |    3 +
 include/net/tcp.h                                  |   13 +-
 include/net/xfrm.h                                 |    6 +-
 include/sound/soc.h                                |    1 +
 include/target/iscsi/iscsi_target_core.h           |    3 +
 include/trace/stages/init.h                        |    4 +-
 include/uapi/linux/net_dropmon.h                   |    2 +
 include/uapi/linux/pci_regs.h                      |    5 +
 init/main.c                                        |   29 +-
 io_uring/sqpoll.c                                  |    6 +
 ipc/msg.c                                          |   14 +-
 kernel/bpf/bpf_inode_storage.c                     |   40 +-
 kernel/bpf/verifier.c                              |   16 +-
 kernel/cgroup/cgroup.c                             |   31 +-
 kernel/cgroup/freezer.c                            |   13 +-
 kernel/events/core.c                               |   34 +-
 kernel/events/uprobes.c                            |   24 +-
 kernel/sched/pelt.c                                |    4 +-
 kernel/trace/ftrace.c                              |   26 +-
 kernel/trace/ring_buffer.c                         |   79 +-
 kernel/trace/trace.c                               |   27 +-
 kernel/trace/trace.h                               |   19 +-
 kernel/trace/trace_events.c                        |    2 +-
 kernel/trace/trace_events_filter.c                 |   41 +-
 kernel/trace/trace_events_trigger.c                |    5 +-
 kernel/trace/trace_hwlat.c                         |   41 +-
 kernel/trace/trace_probe.c                         |   11 +-
 kernel/trace/trace_probe.h                         |    1 +
 kernel/trace/trace_probe_tmpl.h                    |   50 +-
 kernel/trace/tracing_map.c                         |    8 +-
 kernel/workqueue.c                                 |   34 +-
 lib/maple_tree.c                                   |  132 +-
 lib/test_maple_tree.c                              |  154 +-
 lib/xarray.c                                       |    3 +-
 mm/damon/core.c                                    |    4 +-
 mm/huge_memory.c                                   |   53 +-
 mm/hugetlb.c                                       |   23 +-
 mm/internal.h                                      |    1 +
 mm/madvise.c                                       |   64 +-
 mm/memory.c                                        |    9 +
 mm/migrate_device.c                                |   27 +
 mm/vmscan.c                                        |   12 +-
 net/6lowpan/6lowpan_i.h                            |   13 +-
 net/6lowpan/core.c                                 |    2 +-
 net/batman-adv/send.c                              |    1 +
 net/bluetooth/6lowpan.c                            |   18 +-
 net/bluetooth/hci_conn.c                           |   20 +-
 net/bluetooth/hci_event.c                          |    2 +-
 net/bluetooth/hci_sync.c                           |  105 +-
 net/bluetooth/l2cap_core.c                         |   63 +-
 net/bluetooth/l2cap_sock.c                         |    4 +-
 net/bluetooth/smp.c                                |   13 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |   16 +-
 net/can/bcm.c                                      |   55 +-
 net/can/isotp.c                                    |   37 +-
 net/can/j1939/bus.c                                |   34 +-
 net/can/j1939/j1939-priv.h                         |    1 +
 net/can/j1939/transport.c                          |   14 +-
 net/core/dev.c                                     |   16 +-
 net/core/filter.c                                  |   22 +-
 net/core/gro_cells.c                               |    3 +-
 net/core/request_sock.c                            |   24 -
 net/core/skbuff.c                                  |  236 +-
 net/core/skmsg.c                                   |   13 +-
 net/core/sock.c                                    |    1 +
 net/core/stream.c                                  |    6 +-
 net/ethernet/eth.c                                 |    9 +-
 net/ieee802154/core.c                              |    2 +
 net/ieee802154/nl802154.c                          |    2 +-
 net/ipv4/fib_trie.c                                |    3 +-
 net/ipv4/fou_core.c                                |    9 +
 net/ipv4/inet_connection_sock.c                    |   53 +-
 net/ipv4/inet_hashtables.c                         |   10 +-
 net/ipv4/inet_timewait_sock.c                      |    5 +-
 net/ipv4/ip_gre.c                                  |    4 +-
 net/ipv4/tcp.c                                     |    2 +-
 net/ipv4/tcp_bpf.c                                 |   55 +-
 net/ipv4/tcp_cong.c                                |    3 +
 net/ipv4/tcp_fastopen.c                            |    2 +-
 net/ipv4/tcp_input.c                               |    5 +-
 net/ipv4/tcp_ipv4.c                                |   22 +-
 net/ipv4/tcp_metrics.c                             |    2 +-
 net/ipv4/tcp_offload.c                             |    5 +-
 net/ipv4/tcp_output.c                              |    2 +-
 net/ipv4/tcp_timer.c                               |    3 +-
 net/ipv4/udp.c                                     |    1 +
 net/ipv4/udp_offload.c                             |    5 +-
 net/ipv6/addrconf.c                                |    6 +-
 net/ipv6/ip6_fib.c                                 |    3 +
 net/ipv6/ip6_gre.c                                 |    6 +-
 net/ipv6/ip6_output.c                              |    3 +
 net/ipv6/raw.c                                     |    5 +
 net/ipv6/seg6_local.c                              |    7 +
 net/ipv6/sysctl_net_ipv6.c                         |   49 +-
 net/ipv6/tcp_ipv6.c                                |   28 +-
 net/ipv6/tcpv6_offload.c                           |    5 +-
 net/ipv6/udp.c                                     |    6 +
 net/l2tp/l2tp_ip6.c                                |    5 +
 net/mac80211/iface.c                               |   40 +-
 net/mac80211/tx.c                                  |    7 +
 net/mac802154/iface.c                              |    9 +-
 net/mptcp/mptcp_diag.c                             |   26 +-
 net/mptcp/options.c                                |    6 +
 net/mptcp/protocol.c                               |   74 +-
 net/mptcp/protocol.h                               |    8 +-
 net/mptcp/subflow.c                                |   35 +-
 net/netfilter/ipvs/ip_vs_core.c                    |    3 +-
 net/netfilter/ipvs/ip_vs_proto_sctp.c              |    7 +
 net/netfilter/ipvs/ip_vs_proto_tcp.c               |    7 +
 net/netfilter/ipvs/ip_vs_proto_udp.c               |    6 +
 net/netfilter/ipvs/ip_vs_sync.c                    |    9 +-
 net/netfilter/nf_conntrack_expect.c                |   15 +-
 net/netfilter/nf_conntrack_netlink.c               |   36 +-
 net/netfilter/nf_synproxy_core.c                   |   21 +
 net/netlink/af_netlink.c                           |   10 +
 net/netlink/genetlink.c                            |    5 +-
 net/phonet/af_phonet.c                             |    5 +-
 net/rds/af_rds.c                                   |    4 +-
 net/sched/act_gate.c                               |   34 +-
 net/sched/sch_mqprio.c                             |    5 +-
 net/sctp/auth.c                                    |   76 +
 net/sctp/chunk.c                                   |    3 +-
 net/sctp/outqueue.c                                |    7 +-
 net/sctp/primitive.c                               |    3 +-
 net/sctp/sm_make_chunk.c                           |   11 +-
 net/sctp/sm_statefuns.c                            |    3 +-
 net/tipc/bcast.c                                   |    3 +-
 net/tipc/link.c                                    |    6 +-
 net/tipc/monitor.c                                 |   19 +-
 net/tipc/socket.c                                  |    5 +
 net/wireless/nl80211.c                             |    3 +
 net/wireless/scan.c                                |   14 +-
 net/wireless/util.c                                |    4 +-
 net/x25/af_x25.c                                   |    2 +-
 net/xdp/xsk.c                                      |    2 +
 net/xfrm/espintcp.c                                |    5 +-
 net/xfrm/xfrm_ipcomp.c                             |    2 +-
 net/xfrm/xfrm_output.c                             |   25 +-
 net/xfrm/xfrm_policy.c                             |    5 +-
 net/xfrm/xfrm_state.c                              |   11 +-
 scripts/Makefile.extrawarn                         |    4 +
 security/bpf/hooks.c                               |    1 -
 security/keys/encrypted-keys/encrypted.c           |    1 +
 security/keys/gc.c                                 |   13 +
 security/keys/internal.h                           |    2 +
 security/keys/key.c                                |  160 +-
 security/keys/keyctl.c                             |    5 +-
 security/keys/process_keys.c                       |   52 +-
 security/keys/trusted-keys/trusted_core.c          |    1 +
 security/safesetid/lsm.c                           |    8 +-
 security/security.c                                |   25 +-
 security/selinux/hooks.c                           |   22 +-
 security/selinux/ss/services.c                     |    2 +
 security/selinux/xfrm.c                            |    3 +-
 sound/core/compress_offload.c                      |    4 +-
 sound/core/memalloc.c                              |    8 +-
 sound/core/oss/pcm_oss.c                           |   25 +-
 sound/core/pcm_lib.c                               |    2 +
 sound/core/pcm_memory.c                            |    5 +
 sound/core/pcm_native.c                            |   18 +-
 sound/pci/hda/patch_realtek.c                      |    5 +-
 sound/pci/ice1712/ice1712.c                        |   14 +-
 sound/soc/codecs/wcd934x.c                         |    6 +
 sound/soc/fsl/fsl_asrc.c                           |    5 +-
 sound/soc/fsl/fsl_easrc.c                          |    5 +-
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c        |   82 +-
 sound/soc/meson/aiu-fifo-i2s.c                     |   15 +-
 sound/soc/meson/aiu-fifo-spdif.c                   |   14 +-
 sound/soc/meson/aiu-fifo.c                         |    3 +-
 sound/soc/soc-card.c                               |   14 +-
 sound/soc/soc-component.c                          |   36 +-
 sound/soc/soc-dai.c                                |   18 +-
 sound/soc/soc-link.c                               |   18 +-
 sound/soc/soc-pcm.c                                |   18 +-
 sound/soc/soc-utils.c                              |   26 +
 sound/usb/mixer.c                                  |   20 +-
 sound/usb/mixer_scarlett.c                         |   16 +-
 sound/usb/usx2y/usbusx2yaudio.c                    |    4 +-
 tools/bootconfig/Makefile                          |    1 +
 tools/bootconfig/main.c                            |   21 +-
 tools/bootconfig/test-bootconfig.sh                |   48 +-
 tools/gpio/gpio-watch.c                            |    2 +-
 tools/perf/arch/x86/util/intel-bts.c               |    1 +
 tools/perf/arch/x86/util/intel-pt.c                |    1 +
 tools/perf/builtin-record.c                        |    2 +-
 tools/perf/pmu-events/jevents.py                   |    2 +-
 tools/perf/util/hist.c                             |    2 +-
 tools/perf/util/mmap.c                             |    4 +-
 .../testing/selftests/kvm/x86_64/xen_shinfo_test.c |   12 +-
 tools/testing/selftests/lib.mk                     |    6 +-
 tools/testing/selftests/powerpc/Makefile           |    3 +-
 tools/testing/selftests/powerpc/pmu/Makefile       |   46 +-
 virt/kvm/kvm_main.c                                |   55 +-
 virt/kvm/kvm_mm.h                                  |    2 +
 virt/kvm/pfncache.c                                |   13 +
 508 files changed, 10027 insertions(+), 5370 deletions(-)


