Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432874;
	b=ZFj3t+2KQS1nfq+6PmdJ0VG5obDtucX1Rm4kqpflr1sRqDS1v6pDrR8uwcQXDRXYzBg1
	 3d5uOyQJoss4udj0oBQ2M3Qp75im4c+6VydIvLfCVyK03lG/LA6jBPSe0tolOXJ++KRnr
	 qsO2+IoZvIAwNiSnIJIpr+PTWR5OwbA4CdiKAltfoBsLky6sws9Xw/N4FHvGSFIO1W9Ab
	 7nhBwZz6/Toc6QJqMEx9u/Ktgo64sopp4uQf666/zK6QvLxCCW/TnXAd3uqxMHV04eTm5
	 0961Pxu8WhnzS3q0u1m2Y5MIcs0Mtf1Ypwyb2ITp5ULG53R7/1t/dQ1tKtR0TJDz0Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=OJ28qOLE4ulgdz1ZZ9S9IpB1kClAcXzIwLjlyIh1XxY=;
	b=pCCNjXMxN+lv/IfHvkGP8y64SiXiSj+0wulQvVV+SeB0FfrHMwJXMFpy9sXkQnRlz8CF
	 KvinZlblFDv/jLOxoRj8N4nqFxUrT8PSxP5E4s+ra37Shgq5EqWruuLK/PXklDxnAzmsA
	 v1MmQ9UFe4bWe1ix8nuLdPNR3GPdkKfDtn949Phr0ufyRE/SfKf4hg3vqydCYvjupalZU
	 MrTjfGu+X6e9bEb0zPzyIU/dgTzVYvcwBvTq501ajN4oj64ssM/zwiBP3SrPIJ8rZD275
	 VALboZTuxW6ZdTHlck3cqdMZ0kAZ8hHSAUCeqdEmFhF1nuvHR5CtecSpaSASdVr0T1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0/UBo8rd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81B4606A337;
	Wed, 16 Dec 2026 14:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0/UBo8rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337F71F01562;
	Wed, 16 Dec 2026 14:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432874;
	bh=OJ28qOLE4ulgdz1ZZ9S9IpB1kClAcXzIwLjlyIh1XxY=;
	h=From:To:Cc:Subject:Date;
	b=0/UBo8rd72h7aKRh6OmTQCe4Adqf7xqnTVKeT+ES6l8xIzUrIwy4cdoBbqBru6Rml
	 W++UZqOCimtA+S+Z3TRourKoMoDK/KPOO1lE/AFds/CadbEO2Rnr9YqcRe+sCoKAu5
	 O+rMx9HOcomEtb9TYqEp05ptMEVODE366dMfCz6k=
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
Subject: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Wed, 16 Dec 2026 15:35:41 +0100
Message-ID: <20261216145342.712504757@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-7.3.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 7.3.10-rc1
X-KernelTest-Deadline: 2026-12-18T14:54+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 7.3.10 release.
There are 1124 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 7.3.10-rc1

Chris Bannister <kernel@cbannister.uk>
    rtnetlink: look the device up under RTNL in full rtnl_getlink() requests

Kuniyuki Iwashima <kuniyu@google.com>
    net: Rename dev_isalive() to netif_is_alive().

Wang Zhan <wang.zhan@smartx.com>
    net: sysfs: use ops lock for speed and duplex

Wang Zhan <wang.zhan@smartx.com>
    net: sysfs: factor out link settings read

Vincent Larkin <vincent@vincentlarkin.com>
    ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam

Maulik Shah <maulik.shah@oss.qualcomm.com>
    irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode

Oliver Hartkopp <socketcan@hartkopp.net>
    can: bcm: do not remove the procfs entry in bcm_notify()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: proc: remove pointers from CAN specific proc output

Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
    lsm: don't call d_path() when current->fs is NULL

Mickaël Salaün <mic@digikod.net>
    lsm: Preserve full ioctl commands in audit records

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Cool optprobe when dequeuing from optimizing_list

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Make optprobe optimizer multi-generational and asynchronous

Amir Goldstein <amir73il@gmail.com>
    fuse: refuse kernel-internal files as passthrough backing files

Miklos Szeredi <mszeredi@redhat.com>
    fuse: add helpers for EIO return value with kernel message

Miklos Szeredi <mszeredi@redhat.com>
    fuse: fix readdir cache size overflow on 32-bit

Tal Zussman <tz2294@columbia.edu>
    fuse: convert fuse_add_dirent_to_cache() to use folios

YanXin Li <fadouse@pm.me>
    erofs: validate fsoffset alignment and fix metadata reads

Zhiguo Niu <zhiguo.niu@unisoc.com>
    erofs: print error code in erofs_err() of erofs_readdir

Zhiqi Zhang <zhiqizhangg@gmail.com>
    cgroup: Preserve sign for fractional input

Chris Down <chris@chrisdown.name>
    selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min

Francesco Valla <francesco@valla.it>
    spi: virtio: fix mode bits propagation from device to driver

Francesco Valla <francesco@valla.it>
    spi: virtio: drop unused field from private data

Somesh Dey <somesh.dey@oss.qualcomm.com>
    spi: geni-qcom: Fix sub-byte transfer packing and length calculation

Praveen Talari <praveen.talari@oss.qualcomm.com>
    spi: qcom-geni: Add shutdown callback to quiesce hardware on reboot

Yu Zhang <yuz08559@gmail.com>
    thermal: sysfs: take the zone lock in the tzp attribute handlers

Thorsten Blum <blum@kernel.org>
    thermal: sysfs: Fix indentation in create_s32_tzp_attr()

Chengyu Liu <lui2012qwq@gmail.com>
    usb: gadget: r8a66597: free the IRQ before deleting the timer

Pan Chuang <panchuang@vivo.com>
    usb: gadget: Remove redundant dev_err()

Krzysztof Karas <krzysztof.karas@intel.com>
    drm/i915/gem: Count mapped pages in a folio

Andy Shevchenko <andriy.shevchenko@linux.intel.com>
    drm/i915/gem: Use simpler versions of min*()

Ankit Nautiyal <ankit.k.nautiyal@intel.com>
    drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 18

Christian König <christian.koenig@amd.com>
    drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Kent Russell <kent.russell@amd.com>
    drm/amdgpu: Disable XNACK retry on GFX12.1

Alex Sierra <alex.sierra@amd.com>
    drm/amdgpu: disable XNACK replay for all VMIDs on GC 12.1.0 A0

Shiwu Zhang <shiwu.zhang@amd.com>
    drm/amdgpu: retire rb settings from gfx v12.1.0

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu: allow dispatch tunneling on GFX12.1

Mukul Joshi <mukul.joshi@amd.com>
    drm/amd: set CP_HQD_PQ_CONTROL.SCOPE for PM4 and KCQs on GFX 12.1

Claudio Forain <claudioforain@gmail.com>
    drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Harry VanZyllDeJong <hvanzyll@amd.com>
    drm/amd/display: Honor the Replay stream regeneration wait event

Caden Chien <chih-wei.chien@amd.com>
    drm/amdgpu/vpe: align with reg read permission

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: arizona: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: tps65910: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: wm831x: Fix firmware node reference count underflow

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus

Navon John Lukose <navonjohnlukose@gmail.com>
    hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10

Sergio Melas <sergiomelas@gmail.com>
    Documentation: hwmon: (yogafan) Update model reference table and contributors

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: hci_serdev: stop write_work before closing the port

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: hci_serdev: serialize flush with transmit work

Shuai Zhang <shuai.zhang@oss.qualcomm.com>
    Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

Dominik Maier <dmnk@google.com>
    udp: only quit inuse scan early on identical SO_REUSEPORT sockets

Jiayuan Chen <jiayuan.chen@linux.dev>
    udp: fix auto-selected port colliding with an existing SO_REUSEPORT socket

Thomas Weißschuh <linux@weissschuh.net>
    x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild

Hang Zhengyang <hang.zhengyang1010@gmail.com>
    sched_ext: Don't enable or disable a task being forked on class changes

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Fix ops_state and ops.dequeue() locking races in dispatch

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Factor out release_dispatching_and_lock_task_rq()

Marek Szyprowski <m.szyprowski@samsung.com>
    ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs

Marek Szyprowski <m.szyprowski@samsung.com>
    ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs

Paul Cercueil <paul@crapouillou.net>
    ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't let concurrent teardowns move the status backwards

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: set the listen backlog before calling rdma_listen()

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't warn about a status changed by a concurrent teardown

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't let the connection setup overwrite a teardown status

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't let MR work requests miss the QP drain

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from the teardown

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't post a partial PDU after a send error

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't post sends on a torn-down connection

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't register MRs on a torn-down connection

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't warn if a teardown races with the connection setup

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: give back granted receive credits if a send fails

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't expose DMA addresses as iova of our MRs

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't deregister an MR before its registration completed

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: don't accept new connections on a listener being torn down

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: wake up the credit waiters after a failed send

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: use separate cqes for MR registration and invalidation

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: introduce smbdirect_connection_invalidate_rkey() and its logic

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: give back the send credit if waiting for a recv credit fails

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: handle errors from smbdirect_iter_to_sgt()

Stefan Metzmacher <metze@samba.org>
    smb: smbdirect: add smbdirect_socket_get() and smbdirect_socket_put()

ZhangGuoDong <zhangguodong@kylinos.cn>
    smb: client: fix file name conversion on big-endian systems

Enzo Matsumiya <ematsumiya@suse.de>
    smb: client: fix -EACCES when creating read-only file without O_EXCL

Stefan Metzmacher <metze@samba.org>
    smb: client: don't use zero RDMA limits without a connection

Stefan Metzmacher <metze@samba.org>
    smb: client: don't use server->smbd_conn without a reference or lock

Stefan Metzmacher <metze@samba.org>
    smb: client: change server->smbd_conn only under server->srv_lock

Zhenwen Liang <zhenwenliang@google.com>
    smb: client: use clear_and_wake_up_bit() for the inode flag bits

Stefan Metzmacher <metze@samba.org>
    smb: client: use a counter for the nonce of encrypted messages

Elkin Cruz <elkin@google.com>
    smb: client: unlock reconnect_mutex before putting session on terminate

Stefan Metzmacher <metze@samba.org>
    smb: client: return the real error from smbd_get_connection()

Stefan Metzmacher <metze@samba.org>
    smb: client: pass server to smbd_register_mr()

Stefan Metzmacher <metze@samba.org>
    smb: client: pass server to smbd_get_parameters()

Mark Bundschuh <mkbund@amazon.com>
    smb: client: handle zero DataOffset in CIFSSMBRead()

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    smb: client: fix shift of SID authority[0] in sid_to_key_str()

ZhangGuoDong <zhangguodong@kylinos.cn>
    smb: client: fix little-endian values in diagnostic messages

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert DFS target node name from cache charset on mount

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert DFS prefix from cache charset on reconnect

koraynilay <koray.fra@gmail.com>
    ksmbd: fix negative timestamps being saved to disk

koraynilay <koray.fra@gmail.com>
    ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()

Ian Bridges <icb@fastmail.org>
    ksmbd: ignore the allocation size create context on a read-only share

koraynilay <koray.fra@gmail.com>
    ksmbd: fix timestamp corruption on special values

Ian Bridges <icb@fastmail.org>
    ksmbd: fix out-of-bounds read in expired-session LOCK check

Michail Andreas Michalopoulos <mike.michalo@gmail.com>
    smb: compress: fix LZ77 match length on big-endian

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: check FILE__MAP when rechecking remapped backing files

Petr Vaganov <petrvaganoff@gmail.com>
    selinux: fix uninit-value in selinux_socket_connect_helper()

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: do not include the creator sid as part of the superblock context comparison

Christian Göttsche <cgzones@googlemail.com>
    selinux: zero-initialize permission name array in masked av dump

Christian Göttsche <cgzones@googlemail.com>
    selinux: restore the context string on -ESTALE retry

Ziyang Guo <guoziyang25@nudt.edu.cn>
    selinux: recheck backing files on remap_file_pages()

Jiayi Zhang <zhangjiayi1014@gmail.com>
    selinux: read the inode SID once in selinux_inode_permission()

Christian Göttsche <cgzones@googlemail.com>
    selinux: prevent stale AVC insertions after policy changes

Christian Göttsche <cgzones@googlemail.com>
    selinux: keep pending boolean values across policy loads

Christian Göttsche <cgzones@googlemail.com>
    selinux: do not cache permissive grants after enabling enforcing mode

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: wake up blocked senders when no sf left

Chris Mason <mason@kernel.org>
    mptcp: reclaim forward memory after coalescing skbs

Chris Mason <mason@kernel.org>
    mptcp: don't charge the backlog twice at accept()

Chris Mason <mason@kernel.org>
    mptcp: don't charge a shared page twice at accept()

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: count orphans as TCP does

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: limit an orphan probing a zero window

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: keep an orphan while it can send its data

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: pm: kernel: c-flag: keep local_addr_used in sync

Jiaxing Hu <gahing@gahingwoo.com>
    pmdomain: rockchip: switch off the subdomains of a regulator domain at probe

Cunhao Lu <1579567540@qq.com>
    pmdomain: rockchip: Roll back power-on when leaving idle fails

Leonard Lausen <leonard@lausen.nl>
    pmdomain: rockchip: Manage the RK3576 GPU domain supply

Yuwei Chen <2522445001@qq.com>
    pmdomain: samsung: fix device node leak in exynos_pd_probe()

Ryan Brue <ryanbrue.dev@gmail.com>
    pmdomain: mediatek: Don't power cycle domains on probe deferral

Nils Büchner <nils@buechner.me>
    pmdomain: mediatek: mt8183: Fix silent audio from premature sync_state

Yuho Choi <oss.patchbox@gmail.com>
    pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Yige Jiang <yigejiang86@gmail.com>
    pmdomain: imx: gpcv2: Take a reference to each PGC node

Guangshuo Li <lgs201920130244@gmail.com>
    pmdomain: imx: gpc: remove all initialized power domains

Dario Binacchi <dario.binacchi@amarulasolutions.com>
    pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Anfernee Cao <anferneemelokc5@gmail.com>
    pmdomain: core: clear states after freeing them

Jan Sebastian Götte <linux@jaseg.de>
    pmdomain: core: Wait for device link removals before dropping genpd->dev

Jay Hilton <jahilton@janestreet.com>
    perf/core: Use the elapsed period for frequency-mode period adjustment

Phat Dinh <phatdt1116@gmail.com>
    perf/core: Fix UAF from remove_on_exec with perf_event_open()

Usama Arif <usama.arif@linux.dev>
    perf/core: Fix perf_sample_data reuse across software events

Peter Zijlstra <peterz@infradead.org>
    perf/core: Fix perf_pmu_register() sysfs race

wangqing <wangqing7171@gmail.com>
    perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure

Usama Arif <usama.arif@linux.dev>
    perf/core: Don't let BPF programs read an uninitialized sample address

Dominik Maier <dmnk@google.com>
    perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

Peter Zijlstra <peterz@infradead.org>
    perf/core: Cancel hrtimer on perf_pmu_unregister()

Jingyi Sun <1045704958@qq.com>
    perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

Anandu Krishnan E <anandu.e@oss.qualcomm.com>
    misc: fastrpc: remove dead context drain in fastrpc_user_free()

Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
    misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Anandu Krishnan E <anandu.e@oss.qualcomm.com>
    misc: fastrpc: drop the DSP-response reference on channel removal

Jianping Li <jianping.li@oss.qualcomm.com>
    misc: fastrpc: avoid duplicate DMA mappings in fastrpc_create_maps()

guohongyu <guohongyu@cmss.chinamobile.com>
    wifi: nxpwifi: validate tid in the RX reorder-table lookup

Luo Yifan <luoyifan@cmss.chinamobile.com>
    wifi: nxpwifi: validate TID in ADDBA and DELBA command responses

Tristan Madani <tristmd@gmail.com>
    wifi: nxpwifi: validate ext_scan buf_size against event buffer length

Tristan Madani <tristmd@gmail.com>
    wifi: nxpwifi: validate command response size against buffer length

Zhao Li <enderaoelyther@gmail.com>
    wifi: nxpwifi: stop AP when delayed channel switch fails

Zhao Li <enderaoelyther@gmail.com>
    wifi: nxpwifi: own beacon data used by channel switch work

Zhao Li <enderaoelyther@gmail.com>
    wifi: nxpwifi: stop AP TX after preparing channel switch

Zhao Li <enderaoelyther@gmail.com>
    wifi: nxpwifi: cancel channel switch work on teardown

Paulneja <paulnejacontacto@gmail.com>
    wifi: nxpwifi: bound the pairwise-cipher OUI walk to the IE length

Elkin Cruz <elkin@google.com>
    wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX

Vishal Gupta <vishal.gupta_1@philips.com>
    wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()

Xiang Mei <xmei5@asu.edu>
    wifi: nl80211: reject ADD_LINK for an already valid link ID

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: parse wrapper TPE elements without an extension offset

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: fix TPE in channel switch wrapper parsing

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

Qihang <q.h.hack.winter@gmail.com>
    virtiofs: fix lost wakeup on a full virtqueue

Matt Turner <mattst88@gmail.com>
    parisc: Use inc_irq_stat() for the FP assist and unaligned counters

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

James Hilliard <james.hilliard1@gmail.com>
    nvmem: core: validate DT cell bits before allocating the name

Zhengping Zhang <zhengping.zhang@airoha.com>
    nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read

Guixin Liu <kanie@linux.alibaba.com>
    nvme: trace the Set Features Save bit from the right position

Guixin Liu <kanie@linux.alibaba.com>
    nvme: mask the status before checking for Host Identifier Inconsistent

Ankit Gupta <ankit6791@gmail.com>
    nvme: limit Write Zeroes to 65536 logical blocks

Guixin Liu <kanie@linux.alibaba.com>
    nvme: guard nvme_strlen() against all-space strings

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: bound the reservation report retry loop

Zhenwen Liang <zhenwenliang@google.com>
    nvme-tcp: avoid overflow in the R2T length check

Guixin Liu <kanie@linux.alibaba.com>
    nvme-multipath: delete the ANATT timer after draining ana_work

Guixin Liu <kanie@linux.alibaba.com>
    nvme-fcloop: initialize port structures before publishing them

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-fc: initialize I/O queues added during reconnect

Guixin Liu <kanie@linux.alibaba.com>
    nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()

SJ Park <sj@kernel.org>
    mm/damon/core: do not update stat for core filter rejecting region

SJ Park <sj@kernel.org>
    mm/damon/core: make kdamond freezable

SJ Park <sj@kernel.org>
    mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()

Yifan Feng <evanfengff@gmail.com>
    mm/damon/core: do not overwrite wmarks.activated in damos_commit()

David Carlier <devnexen@gmail.com>
    mm/damon/stat: avoid 32-bit overflow in idle time milliseconds

Jernej Skrabec <jernej.skrabec@gmail.com>
    mmc: sunxi: Report manual stop errors correctly

Samarth Narang <samarth.colleges@gmail.com>
    mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Arnd Bergmann <arnd@arndb.de>
    mmc: sh_mmcif: rework sg_miter handling

Hans de Goede <johannes.goede@oss.qualcomm.com>
    mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Matthew Schwartz <matthew.schwartz@linux.dev>
    mmc: sdhci-pci-gli: GL9767: Wait for UHS-II wakeup before LPM

Sean Rhodes <sean@starlabs.systems>
    mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout

Christophe Kerello <christophe.kerello@foss.st.com>
    mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

Christophe Kerello <christophe.kerello@foss.st.com>
    mmc: mmci: stm32: reset and restore SDMMC state on system resume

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

Jonathan Schmid <kernel@picomail.one>
    mmc: core: clear MQRQ_XFER_SINGLE_BLOCK for new requests

Kees Cook <kees@kernel.org>
    mmc: mmc_test: Set "cnt" to the allocated size explicitly

Brandt, Oliver - Lenze <Oliver.Brandt@lenze.com>
    mmc: dw_mmc: Read clk-phase DT settings earlier

BeaCox <0xbeac@gmail.com>
    mmc: dw_mmc: drain bh_work on host removal

Artem Novak <artem122novak@gmail.com>
    mmc: bcm2835: restore scatterlist after DMA setup failure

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

Myeonghun Pak <mhun512@gmail.com>
    memstick: rtsx_usb_ms: disable poll_card work on removal

Myeonghun Pak <mhun512@gmail.com>
    memstick: r592: shut down the detect timer on removal

Changyul Lee <lcy8047@gmail.com>
    memstick: core: Remove the host ID after device_del()

Manik Bajpai <manik.bajpai@intel.com>
    media: intel/ipu6: serialize vma_list accesses in the DMA ops

Valerii Sokolov <valerii.sokolov@pm.me>
    media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()

Valerii Sokolov <valerii.sokolov@pm.me>
    media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()

Ricardo Ribalda <ribalda@chromium.org>
    media: videobuf2: publish buffers in bufs_bitmap under mmap_lock

Arpith Alexander <arpith99@gmail.com>
    media: ivsc: csi: Add sensor node in bound callback

Caspar Adriani <caspar.adriani@proton.me>
    media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path

Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
    media: amd: isp4: return capture buffers with V4L2_FIELD_NONE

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

Antoni Marzec <amarzec@outlook.com>
    Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Lee Jones <lee@kernel.org>
    Input: wacom_w8001 - use reinit_completion() in w8001_command()

Lee Jones <lee@kernel.org>
    Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()

Fil Dunsky <filipp.dunsky@gmail.com>
    Input: sx8654 - use the SX8650 soft-reset register

Fil Dunsky <filipp.dunsky@gmail.com>
    Input: sx8654 - check SX8650 status read errors

Lee Jones <lee@kernel.org>
    Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs

Lee Jones <lee@kernel.org>
    Input: stinger - zero-initialise driver state in stinger_connect()

Pooyan Azad <pooyan.azadparvar@gmail.com>
    Input: raydium_i2c_ts - validate report parameters

Lee Jones <lee@kernel.org>
    Input: pinephone-keyboard - request IRQ before registering input device

Wentao Liang <vulab@iscas.ac.cn>
    Input: pinephone-keyboard - fix firmware node reference leak

Lee Jones <lee@kernel.org>
    Input: mt6779-keypad - enable keypad clock before programming registers

Lee Jones <lee@kernel.org>
    Input: matrix_keypad - only stop and start active device across sleep

Aibing Chen <chenaibing@cmss.chinamobile.com>
    Input: ili210x - widen the firmware address types

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    Input: goodix - sync the irq controller while starting firmware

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
    Input: applespi - disable touchpad registration work on removal

Anand Moon <linux.amoon@gmail.com>
    i2c: spacemit: Avoid sleeping during bus reset in atomic context

Stephen Howell <howels@allthatwemight.be>
    i2c: rtl9300: set sda_num before registering adapters

Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
    i2c: riic: Wait for bus free after bus recovery

Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
    i2c: riic: Fix the bus busy poll timeout units

Lee Jones <lee@kernel.org>
    i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer

Cong Nguyen <congnt264@gmail.com>
    i2c: omap: do not deselect the mux-state twice in remove()

Tanmay Jagdale <tanmay@marvell.com>
    i2c: octeon: Fix infinite loop in clock divisor calculation

Lee Jones <lee@kernel.org>
    i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()

Lee Jones <lee@kernel.org>
    i2c: cgbc: Propagate hardware errors when polling read status

Markus Haberlander <markus.haberlander@rosenberger.com>
    i2c: cgbc: Fetch the status of a write transfer

Mario Limonciello <mario.limonciello@amd.com>
    Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

Ziheng Wei <zihengw03@163.com>
    firewire: core: defer old_rom assignment until kmemdup() succeeds

Imre Kaloz <kaloz@kernel.org>
    firewire: core: retry page batch allocation in fw_iso_buffer_alloc()

Imre Kaloz <kaloz@kernel.org>
    firewire: ohci: retry page batch allocation in ar_context_init()

Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
    EDAC/versalnet: Fix use-after-free in remove_one_mc()

Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
    EDAC/versalnet: Use designated initializer for rpmsg_channel_info

Prasanna Kumar T S M <ptsm@linux.microsoft.com>
    EDAC/versalnet: Fix device_register() error handling in init_one_mc()

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Defer probe until power domains are available

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks

Uladzislau Rezki (Sony) <urezki@gmail.com>
    mm/vmalloc: use dedicated unbound workqueues for vmap drain

Zhan Xusheng <zhanxusheng@xiaomi.com>
    mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters

Zhan Xusheng <zhanxusheng@xiaomi.com>
    mm/slab: don't queue the page cache work under krcp->lock

David Hildenbrand (Arm) <david@kernel.org>
    mm/rmap: avoid reusing batched TLB flush generations

Aveline Noir <jm5905938@gmail.com>
    mm/hmm: account for subpage offsets in device-private PMDs

Jason Xing <kerneljasonxing@gmail.com>
    net: reset the mac header in __dev_direct_xmit()

James Clark <jjc@jclark.com>
    net: phy: broadcom: fix one-step P2P timestamping

James Clark <jjc@jclark.com>
    net: phy: broadcom: fix two-step P2P timestamping

Curtis McBurney <cmcburney@telcobridges.com>
    net: keep txq->trans_start on repeated netif_tx_stop_queue()

Keisuke Tsukuda <tkdkei@outlook.jp>
    net: fec: fix TSO DMA mapping failure handling

Sandeep Haemoon <sandeeph@loljews.com>
    net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
    net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Todd Freed <toddfreed@meta.com>
    net: don't fragment decrypted skbs

Wentao Liang <vulab@iscas.ac.cn>
    net/x25: release the route on a nonblocking connect

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: act_gate: bound the cycle time and start time arithmetic

Weidong Wang <weidongw@illinois.edu>
    net/rds: tcp: bound the memory held for an incoming message

Todd Freed <toddfreed@meta.com>
    net/mlx5e: ring the tx doorbell when an accel offload drops a packet

Todd Freed <toddfreed@meta.com>
    net/mlx5e: psp: tso: replace only the length in checksum seed

Mikko Perttunen <mperttunen@nvidia.com>
    soc/tegra: pmc: Support nested PMC power domains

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

Selvarasu Ganesan <selvarasu.g@samsung.com>
    phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access

Niklas Cassel <cassel@kernel.org>
    PCI: dw-rockchip: Clear stale link down interrupt before unmasking it

Krzysztof Wilczyński <kwilczynski@kernel.org>
    PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

Rui Cao <i@udp0.com>
    power: supply: mt6360_charger: Set the input voltage limit in CHG_CTRL6

Christian Loehle <christian.loehle@arm.com>
    power: supply: max77759: initialize registration, configurations

André Draszik <andre.draszik@linaro.org>
    power: supply: core: fix use-after-free of supplier names

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    seg6: check segments_left in the pulled SRH to fix an out-of-bounds read

Lin Jiapeng <jiapenglin@tencent.com>
    sctp: preserve the peer transport during INIT error cleanup

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    uprobes: Add missing read memory barrier in prepare_uprobe()

Bin Luo <luob87709@gmail.com>
    tracing: Sync and disable fsnotify_work before removing trace instance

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

Shakeel Butt <shakeel.butt@linux.dev>
    memcg: free the private ID of a memcg that never comes online

Eric Biggers <ebiggers@kernel.org>
    lib/crypto: gf128hash: Link libgf128hash before libaes

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: serialize receive permission checks with IPC_SET

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: keep expelled receivers from taking new messages

Maoyi Xie <maoyixie.tju@gmail.com>
    ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Frederick Lawler <fred@cloudflare.com>
    ice: Fix page fault on XDP_PASS skb allocation failure

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    firmware: stratix10-svc: Use proper atomic to fix possible double free

Christian Brauner <brauner@kernel.org>
    fuse: make readdir requests big enough for the largest dirent

Miklos Szeredi <mszeredi@redhat.com>
    fuse: don't truncate under a shared inode lock in fuse_direct_IO()

Chris Mason <mason@kernel.org>
    fprobe: Use unique IDs to tell fprobes apart

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    devlink: fix bus name copy size in notify filter set

Eric Biggers <ebiggers@kernel.org>
    crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths

Patrick Delaunay <patrick.delaunay@foss.st.com>
    cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup: don't lose a task in css_task_iter when a migration fails

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup/freezer: check own tasks and descendants for the frozen state

Ido Schimmel <idosch@nvidia.com>
    bridge: mcast: Fix source list rollback on failure

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Quirk INTEL SSDSC2KB480G8 max_sectors

Roman Gushchin <roman.gushchin@linux.dev>
    6lowpan: fix netdev_priv() type confusion in lowpan_event()

Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
    tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L

Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
    tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3E

Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
    tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H

Johan Hovold <johan@kernel.org>
    tty: reset ldisc to N_TTY on reopen after hangup

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Let the reader spin on head page update

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Avoid reader_lock deadlock during panic

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote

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

Suyuan Wang <stevewong@hust.edu.cn>
    thunderbolt: Keep the USB4 port when component_add() fails

Mika Westerberg <mika.westerberg@linux.intel.com>
    thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    phy: rockchip: inno-hdmi: Fix potential stale clock provider

Lee Jones <lee@kernel.org>
    thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure

Lee Jones <lee@kernel.org>
    thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()

Lee Jones <lee@kernel.org>
    thermal: int3400: Clean up ODVP attributes after unregistering thermal zone

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: sideband: check virt device under xhci lock when stopping endpoints

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: sideband: avoid use-after-free of stale virt device pointer

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: fix use-after-free for errors mid TD on empty halted rings

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()

Alex Kononov <alex@albefly.com>
    usb: xhci: Demote isoch buffer overrun message to debug level

Michal Pecio <michal.pecio@gmail.com>
    usb: xhci: Fix ep0 maxpacket update on enabled slots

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

Neill Kapron <nkapron@google.com>
    usb: gadget: f_fs: Fix -Wformat-truncation in proxy endpoint names

Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
    usb: gadget: f_ncm: prevent double-free of OS descriptor table

Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
    usb: gadget: f_ncm: do not notify from ncm_set_alt()

Boyan Liu <yymhvert@gmail.com>
    usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Yu Zhang <yuz08559@gmail.com>
    usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock

Keisuke Tsukuda <tkdkei@outlook.jp>
    usb: gadget: f_hid: keep GET_REPORT request across disable

Joonhoe Kim <26rote@gmail.com>
    usb: typec: ucsi: Leave the mux to the altmode driver for alt mode partners

Aleksei Berezin <8967858b87@gmail.com>
    usb: typec: ucsi: acpi: Add quirk for ASUS ROG Zephyrus Duo 16 GX650PI

Fang Xieyan <fangxy@xiaopeng.com>
    usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: pch_udc: Disable VBUS work before removing the gadget

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: ncm: validate the NDP chain before parsing

Yingjie Wang <x-professor@outlook.com>
    usb: gadget: midi2: copy configfs strings for live functions

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: m66592-udc: Free the IRQ before unmapping registers

Kyle Farrell <kaf@nwlink.com>
    usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    usb: gadget: f_tcm: put the overlapped command's request back on ep_cmd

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

Michal Pecio <michal.pecio@gmail.com>
    usb: hcd: Cancel BH giveback works on removal

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: tegra-xudc: Disable reset delayed works

Myeonghun Pak <mhun512@gmail.com>
    usb: gadget: tegra-xudc: Unregister VBUS notifier

Yaohan Li <shunsheng1218@gmail.com>
    usb: gadget: u_audio: call period elapsed under the stream lock

Kyle Farrell <kaf@nwlink.com>
    usb: gadget: u_audio: don't exceed maxpacket when adding a residue frame

Alexey Charkov <alchark@flipper.net>
    usb: gadget: udc: Clear a pending connection when starting the UDC

Josef Bacik <josef@toxicpanda.com>
    usb: gadget: uvc: fix oops on a premature STREAMON

Priyanka Mani <priyankamani2100@gmail.com>
    usb: gadget: uvc: fix dwFrameInterval array leak on frame removal

Anuj Bolewar <bolewara@gmail.com>
    usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Liu Chao <liuc63@xiaopeng.com>
    usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()

Chengyu Liu <lui2012qwq@gmail.com>
    usb: musb: dsps: free the VBUS interrupt before the child teardown

Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
    usb: musb: Disable the D+ pullup during system suspend

Chengyu Liu <lui2012qwq@gmail.com>
    usb: musb: cancel the delayed works after quiescing the interrupt

Myeonghun Pak <mhun512@gmail.com>
    usb: mtu3: Prevent dr_work rearm during teardown

Ryan Brue <ryanbrue.dev@gmail.com>
    usb: mtu3: don't run gadget completion callbacks with interrupts disabled

Fabrice Gasnier <fabrice.gasnier@foss.st.com>
    usb: misc: onboard-hub: add support for Microchip USB2422

Mehmet Ilhan Bayoglu <memobayoglu2007@gmail.com>
    usb: quirks: add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3

David Pieters <davidpieters1978@gmail.com>
    USB: quirks: add USB_QUIRK_NO_LPM for ELECOM DEFT Pro TrackBall

Bram van den Heuvel <bram@vandenheuvel.online>
    USB: quirks: add NO_LPM for Kingston DataTraveler Duo

Danny Zimmer <dzimmer50@googlemail.com>
    USB: quirks: add DEVICE_QUALIFIER quirk for Mobapad C2 Lite gamepad

Miao Li <limiao@kylinos.cn>
    usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Haowen Bai <baihaowen88@gmail.com>
    usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Thomas Touhey <thomas@touhey.fr>
    usb: storage: add quirks for CASIO calculators

Johan Hovold <johan@kernel.org>
    USB: serial: mct_u232: fix NULL-deref on open() failure

Haowen Tu <tuhaowen@uniontech.com>
    USB: serial: f81232: drain work on failed open

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: do not count psock->ingress_skb as data to read

Mahdi Yari <m.yary16@gmail.com>
    usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Amaan Cheval <amaan.cheval@gmail.com>
    xsk: initialize the struct netdev_bpf passed to ndo_bpf

Jason Xing <kerneljasonxing@gmail.com>
    xsk: fill in header offsets for TX checksum offload

Pengfei Zhang <zhangfeionline@gmail.com>
    workqueue: Fix stall on pending pwq with no inactive work items

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe: Reject vm_ops->access on BO mappings of an unplugged device

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/oa: Use the drm device address_space for the OA stream fd

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/oa: Ignore a HW tail pointer outside the OA buffer

Matthew Auld <matthew.auld@intel.com>
    drm/xe/vm: restore userptr invalidations on VMA op unwind

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/xe/vf: Free preempt fences on rebind worker retry

Matthew Auld <matthew.auld@intel.com>
    drm/xe/sa: allow callers to specify interruptible suballocator waits

Matthew Auld <matthew.auld@intel.com>
    drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

Philipp Stanner <phasta@kernel.org>
    drm/sched: Prevent overwrite of non-existing timestamp

Luděk Habarta <habarta.ludek@gmail.com>
    drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Beomseok Kim <dilddream31@gmail.com>
    drm/nouveau: Clear fence channel in no-signaling path

Frédéric Mahé <frederic.mahe@cirad.fr>
    drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm: Fix sched_prio inversion within a ring

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/msm: Check drm_sched_entity_init() return value

Akhil P Oommen <akhilpo@oss.qualcomm.com>
    drm/msm/a6xx: Reset preemption records across suspend

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/a6xx: Fix stale boot up BW vote

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/a6xx: Fix GMU shutdown idle check

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/devfreq: Record idle_time at GPU idle onset

Roman Vivchar <rva333@protonmail.com>
    drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels

Yige Jiang <yigejiang86@gmail.com>
    drm/mediatek: Keep the mutex node reference across deferred binds

Ben Grisdale <bengris32@protonmail.ch>
    drm/mediatek: dsi: Fix handling of long packet reads

Suyuan Wang <stevewong@hust.edu.cn>
    drm/imagination: Don't truncate the layer count in max_rts

Suyuan Wang <stevewong@hust.edu.cn>
    drm/imagination: Destroy the common FW object when HWRT data setup fails

Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
    drm/i915: Reject relocation writes to RO userptr

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk

Suraj Kandpal <suraj.kandpal@intel.com>
    drm/i915/pps: Reject eDP ports whose PPS is already in use

Krzysztof Karas <krzysztof.karas@intel.com>
    drm/i915/gem: Free sg table on failure to acquire second folio

Ankit Nautiyal <ankit.k.nautiyal@intel.com>
    drm/i915/dsc: Fix the helper range_bpg_offset()

Ankit Nautiyal <ankit.k.nautiyal@intel.com>
    drm/i915/dsc: Fix QP table index calculation for bpp selection

Frederik Schwan <freswa@archlinux.org>
    drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
    drm/i915/dip: Write the DIP header last

Suraj Kandpal <suraj.kandpal@intel.com>
    drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/alpm: Track the configured transcoder lifetime

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/etnaviv: Check drm_sched_entity_init() return value

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/etnaviv: Release context id on failure

Yige Jiang <yigejiang86@gmail.com>
    drm/exynos: hdmi: put bridge reference on probe failure

Arun Iyengar <aiyengar1990@gmail.com>
    drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0 timings preferred

Changyul Lee <lcy8047@gmail.com>
    drm/amdkfd: lock event_mutex while counting events for CRIU

Yaohan Li <shunsheng1218@gmail.com>
    drm/amdkfd: invalidate destroyed events and track all active waiters

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: Fix leaked PTL disable request on process exit

Zhu Lingshan <lingshan.zhu@amd.com>
    drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Felix Kuehling <felix.kuehling@amd.com>
    drm/amdkfd: Check ownership of device pages for DMA mapping

David Francis <David.Francis@amd.com>
    drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Xiaogang Chen <xiaogang.chen@amd.com>
    drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_finalize

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: return the memory violation data to the debugger

Aveline Noir <jm5905938@gmail.com>
    drm/amdkfd: preserve the byte address when removing retry faults

Alex Deucher <alexander.deucher@amd.com>
    drm/amdkfd: move TBA/TMA back to system memory

Hongyan Xu <getshell@seu.edu.cn>
    drm/amdkfd: fix use-after-free in create_process() error path

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs

Felix Kuehling <felix.kuehling@amd.com>
    drm/amdkfd: Fix context ID cleanup after failures

Xiaogang Chen <xiaogang.chen@amd.com>
    drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path

Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>
    drm/amdgpu: wait for queued user submissions at suspend

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: unlink userptr bo_vas under the notifier_lock

Yifan Zhang <yifan1.zhang@amd.com>
    drm/amdgpu: skip PCI slot reset and resume if the device was not prepared

Mario Limonciello <mario.limonciello@amd.com>
    drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: reject userptr BOs at address 0

Kevin Wang <kevin.wang@amd.com>
    drm/amdgpu: preserve userqueue WPTR BO relative offset

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu: move tmz init into early_init()

Perry Yuan <perry.yuan@amd.com>
    drm/amdgpu: keep PTL disable requests across GPU reset and resume

Philipp Stanner <phasta@kernel.org>
    drm/amdgpu: Fix timestamp misordering

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    drm/amdgpu: Fix potential stale ACP domain on initialization failure

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu: allow dispatch tunneling on GFX12

Zhigang Luo <Zhigang.Luo@amd.com>
    drm/amdgpu: align the sysvm GART start to 8GB

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: use a single clear entity on some chips

chong li <chongli2@amd.com>
    drm/amdgpu: post the ASIC after the reset done at init time

Mario Limonciello <mario.limonciello@amd.com>
    drm/amdgpu: Match VFCT using initial PCI bus number

Ruijing Dong <ruijing.dong@amd.com>
    drm/amdgpu: keep the commit padding when re-emitting submissions

Ian Rogers <irogers@google.com>
    drm/amdgpu: initialize r in amdgpu_vm_bo_update()

Ian Rogers <irogers@google.com>
    drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: fix NULL deref in error path

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu: add helper for determining removable devices (USB4, TB)

Thomas Zimmermann <tzimmermann@suse.de>
    drm/ast: Add an option to disable Write-Combine

Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
    drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
    drm/amd/display: Skip DSC padding borrow estimate for zero padding

Zhikai Zhai <zhikai.zhai@amd.com>
    drm/amd/display: Power up eDP when detect link

Harry Wentland <harry.wentland@amd.com>
    drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

Michael Strauss <michael.strauss@amd.com>
    drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Harry Wentland <harry.wentland@amd.com>
    drm/amd/display: Add RGBA8888 surface pixel format support

Benjamin Cheng <benjamin.cheng@amd.com>
    drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd

Prike Liang <Prike.Liang@amd.com>
    drm/amdgpu/mes: keep the RS64 context slot bitmaps across MES re-init

Christoph Berliner <caberliner@gmail.com>
    drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz

Mario Limonciello <mario.limonciello@amd.com>
    drm/amd: Apply the suspend state guard to dGPUs

Priya Hosur <Priya.Hosur@amd.com>
    drm/amd/pm: restore the forced performance level after a reset

Benjamin Cheng <benjamin.cheng@amd.com>
    drm/amdkfd: reserve TTM move fences

Christoph Berliner <caberliner@gmail.com>
    drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs

Benjamin Cheng <benjamin.cheng@amd.com>
    drm/amdgpu/gem: reserve fences on the VM root PD

Ryan Brue <ryanbrue.dev@gmail.com>
    drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP

Mario Limonciello <mario.limonciello@amd.com>
    drm/radeon: Match VFCT using initial PCI bus number

Xiaolei Wang <wangxiaolei01@kaihong.com>
    drm/v3d: Fix double free of query arrays on parse failure

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix incorrect pull-up reporting

Paul Cercueil <paul@crapouillou.net>
    pinctrl: ingenic: Swap ID_X1600 and ID_X1830

H. Nikolaus Schaller <hns@goldelico.com>
    pinctrl: ingenic: Fix hardware dual-edge interrupts on X1600

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied

Haipeng Lin <jimmie.lin@gmail.com>
    pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix a use-after-free bug in system shutdown path

Elkin Cruz <elkin@google.com>
    pinctrl: tegra186: Fix register bank for AON drive pin groups

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: tps6586x: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: twl6040: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: cros-ec: Fix firmware node reference count underflow

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    gpio: mpsse: return -ENODEV when the USB interface is gone

Hiroki Nakajima <3na7nanana@gmail.com>
    gpio: cadence: Restore irqsave locking for the generic chip lock

Maxin B. John <maxin.john@gmail.com>
    gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Haocheng Yu <l1za0.sec@gmail.com>
    gpio: cdev: fix memory leak in lineinfo_changed_notify

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: fix one-byte overflow in lookup entry key show

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: report the right dev_name before the device is live

Arun Iyengar <aiyengar1990@gmail.com>
    gpio: sysfs: free the chip attribute group name on unexport

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: remove the shared GPIO proxies before freeing the remaining IRQs

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: let the character device free its IRQs first on chip removal

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: use the of_xlate() result when hogging lines

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: cdev: don't leak the IRQ name when the chip is removed

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: cdev: do not free line IRQs again after the chip is removed

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: cdev: don't report a failed line read as an edge

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: cdev: don't sleep in the SRCU read section in read()

Chengyu Liu <lui2012qwq@gmail.com>
    usb: phy: gpio-vbus: free the interrupt before cancelling the work

Dean Sellers <dean@sellers.id.au>
    gpio: pca953x: restore output registers before direction on resume

Yifan Feng <evanfengff@gmail.com>
    ftrace: Reject "!!" in front of a set_ftrace_filter command

Kalesh Singh <kaleshsingh@google.com>
    mm: swap: make swap_header badpages a flexible array

Shukai Ni <shukai.ni@kuleuven.be>
    tee: fix page count in register_shm_helper() error path

Georgiy Osokin <g.osokin@auroraos.dev>
    tee: shm: don't warn on an oversized page array in register_shm_helper()

Tyler Baker <tyler.baker@oss.qualcomm.com>
    tee: shm: sync DMA memory for the device before it is lent

Hongyan Xu <getshell@seu.edu.cn>
    tee: avoid accessing dma-buf shared memory after put

Philipp Stanner <phasta@kernel.org>
    dma-buf: dma-fence: Fix timestamp misordering

Philipp Stanner <phasta@kernel.org>
    dma-buf/dma-fence: Prevent misordering for error checks

zhangchujun <zhangchujun@cmss.chinamobile.com>
    efivarfs: fix off-by-one in efivar_validate() variable name matching

Ard Biesheuvel <ardb@kernel.org>
    efi: pstore: Make pstore_disable parameter read-only again

Ard Biesheuvel <ardb@kernel.org>
    efi: efivars: Don't dereference NULL __efivars in efivar_lock()

Ard Biesheuvel <ardb@kernel.org>
    efi: Don't destroy runtime workqueue on efisubsys_init() failure

Ard Biesheuvel <ardb@kernel.org>
    efi/zboot: arm64: Add missing barrier after cache maintenance

Mikko Perttunen <mperttunen@nvidia.com>
    arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210

Mikko Perttunen <mperttunen@nvidia.com>
    arm64: tegra: Override ethernet FIFO sizes on Tegra194

Ard Biesheuvel <ardb@kernel.org>
    arm64: Fix transient negative image size observed by the linker

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: mm: Add an ISB after remapping the KPTI page-table slot

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: pi: Add an ISB after mapping the FDT in the initial ID map

Rui Qi <qirui.001@bytedance.com>
    arm64: module: Use text-poke for late PLT/veneer emission

Yadong Qi <yadong.qi@linux.alibaba.com>
    arm64: fixmap: fix missing break-before-make in __set_fixmap()

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: mm: Don't defer the barriers when installing a fixmap entry

Arun Iyengar <aiyengar1990@gmail.com>
    iommu/vsi: Unlink the IOMMU from its old domain under that domain's lock

Arun Iyengar <aiyengar1990@gmail.com>
    iommu/vsi: Don't use the identity domain as a paging domain

Daniel Wade <danjwade95@gmail.com>
    scsi: target: iscsi: Queue login_work under sk_callback_lock

John Garry <john.garry@linux.dev>
    scsi: core: Clear cmd->flags for terminal queuing error

Zakaria Belkadi <zakaria.belkadi@inria.fr>
    scsi: target: core: Reject emulated data-in commands with a data-out buffer

Yaohan Li <shunsheng1218@gmail.com>
    scsi: ufs: core: Disable exception work before removing hwmon

Nilesh Javali <njavali@marvell.com>
    scsi: qla2xxx: Take the port from ISP control/status

Hongyu Guo <guohongyu@cmss.chinamobile.com>
    scsi: leapraid: Bound the phy index used to update card links

Louis Sautier <sautier.louis@gmail.com>
    scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Stanley Jhu <stanleyjhu@google.com>
    scsi: rpmb: core: Guard frame requests and teardown with mutex

Ciro Iriarte <ciro.iriarte+software@gmail.com>
    scsi: target: core: Compare all six ISID bytes when identifying a nexus

Weibin Liu <liuwb@xiaopeng.com>
    scsi: mpt3sas: Validate data_out size before SMP link-reset check

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Weidong Wang <weidongw@illinois.edu>
    scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Laurence Oberman <loberman@redhat.com>
    scsi: scsi_dh_alua: Set handler_data before alua_initialize()

Niklas Cassel <cassel@kernel.org>
    scsi: scsi_ioctl: Require write access for the depopulation commands

Cryolitia PukNgae <cryolitia@uniontech.com>
    hwmon: (gpd-fan) Allow forcing the Duo board quirk

Rosen Penev <rosenp@gmail.com>
    hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes

Rosen Penev <rosenp@gmail.com>
    hwmon: (it87) Clamp limit values before converting them

James Buck <jbuck2005+linux@gmail.com>
    hwmon: (scmi) Keep sensors the platform cannot configure

Pengpeng Hou <hppiscas@163.com>
    hwmon: (ltq-cputemp) depend on HWMON=y

Pengpeng Hou <hppiscas@163.com>
    hwmon: (lan966x) Select the MMIO regmap backend

Pengpeng Hou <hppiscas@163.com>
    hwmon: (vexpress) use IS_ENABLED() for CONFIG_REGULATOR_VEXPRESS

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Pengpeng Hou <hppiscas@163.com>
    hwmon: (xdp710) export the OF module alias

William A. Kennington III <william@wkennington.com>
    hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (emc2305) fix division by zero for a small tach reading

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (tmp513) avoid divide by zero from rounded-down current LSB

Aveline Noir <jm5905938@gmail.com>
    hwmon: (coretemp) Fix missing sensors with uneven core counts

Praneeth Balasubramanian <praneethb2002@gmail.com>
    hwmon: (it87) Lock the device while reading the temperature sensor type

Guenter Roeck <linux@roeck-us.net>
    hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Add missing cnt increment for remote ring buffers

Markus Haberlander <markus.haberlander@rosenberger.com>
    hwmon: (cgbc-hwmon) Add module alias

Emmanuel Grumbach <emmanuel.grumbach@intel.com>
    wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices

Emmanuel Grumbach <emmanuel.grumbach@intel.com>
    wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW

Jun Yang <junvyyang@tencent.com>
    sctp: preserve stream scheduler across outq teardown

Felix K. <fk@mutemail.de>
    wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix K. <fk@mutemail.de>
    wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us

Shunsuke Nagashima <shunsuke@nagashi.ma>
    wifi: ath10k: fix status of bundled mgmt tx completions

Nikhil P. Rao <nikhil.rao@amd.com>
    ionic: limit TSO segments to the minimum Tx ring size

Nikhil P. Rao <nikhil.rao@amd.com>
    ionic: reject Tx ring sizes below the minimum

Piyus Kedia <piyus@iiitd.ac.in>
    can: j1939: do not pass a NULL skb to the socket layer

Felix Hoffmann <f3lix.dev@gmx.de>
    can: j1939: avoid address-claim timer deadlock

Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
    can: mcp251x: deliver the TX echo before RX frames of the same pass

Zhu Ling <zhuling0805@qq.com>
    can: netlink: fix static FD-NON-ISO mode validation

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: reject socket options while a transfer is active

Oliver Hartkopp <socketcan@hartkopp.net>
    can: bcm: use a private mutex instead of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: bcm: copy the CAN frames outside of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: raw: use a private mutex instead of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: use a private mutex instead of lock_sock()

Zhu Ling <zhuling0805@qq.com>
    can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing

Zhu Ling <zhuling0805@qq.com>
    can: netlink: fix CAN XL PWM attribute sizing

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    can: flexcan: Fix probing for m68k/coldfire

Marc Kleine-Budde <mkl@pengutronix.de>
    can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

Masanori Suto <suto@geek-masa.com>
    ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000

Carl Egbert <egbertcarl@gmail.com>
    ALSA: hda/realtek: Fix mute LED regression on ThinkPad T440/T450 family

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    ALSA: us144mkii: Do not submit a MIDI URB when there is no data

Zhang Heng <zhangheng@kylinos.cn>
    ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th

Hanxiang Xu <xuhx@hust.edu.cn>
    ALSA: ctxfi: wait for a running system-timer callback in the free path

Takashi Iwai <tiwai@suse.de>
    ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

J Sangster <jdsangster24@gmail.com>
    ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Ismaïl Bahloul <ismail@ismailbahloul.com>
    ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

Seyediman Seyedarab <imandevel@gmail.com>
    ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X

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

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: MGMT: Retain the selected legacy advertising schedule ID

Amaan Cheval <amaan.cheval@gmail.com>
    gve: do not verify the XDP configuration on program or pool removal

Ankit Garg <nktgrg@google.com>
    gve: fix checksum state and gso_segs of HW-GRO packets

Ruide Cao <caoruide123@gmail.com>
    l2tp: revalidate IPv6 flowlabel after ancillary data

Todd Freed <toddfreed@meta.com>
    psp: don't encapsulate ipv6 packets with extension headers

Todd Freed <toddfreed@meta.com>
    ipv4: icmp: don't quote decrypted payload in icmp errors

Todd Freed <toddfreed@meta.com>
    ipv6: don't send redirects for decrypted skbs

Todd Freed <toddfreed@meta.com>
    ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors

Ruide Cao <caoruide123@gmail.com>
    ipv6: raw: revalidate flowlabel after ancillary data

Ido Schimmel <idosch@nvidia.com>
    ipv6: Do not insert a route whose nexthop device left the netns

Vincent Jardin <vjardin@free.fr>
    ipv6: check the scope of the best source address candidate in a VRF

Ruide Cao <caoruide123@gmail.com>
    ipv6: udp: revalidate flowlabel after ancillary data

Xiang Mei <xmei5@asu.edu>
    udp: unlink GSO segments before per-segment receive

Wang Guangke <gkwang@linx-info.com>
    mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculation

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    memory: atmel-ebi: Disable SMC clock on probe failure

Chris Down <chris@chrisdown.name>
    mm: memcontrol: don't lose track of exiting OOM victims

Oleksandr Natalenko <oleksandr@natalenko.name>
    mm/swapfile: really fix integer overflow in swap_show() and swapon()

Alexandre Ghiti <alex@ghiti.fr>
    mm, swap: only prefer nonfull clusters on synchronous devices

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal

Runyu Xiao <runyu.xiao@seu.edu.cn>
    memory: fsl_ifc: guard optional NAND IRQ cleanup

Alice Ryhl <aliceryhl@google.com>
    rust_binder: use u64 for node and handle reference counts

Alice Ryhl <aliceryhl@google.com>
    rust_binder: align scatter-gather buffers to u64

Alice Ryhl <aliceryhl@google.com>
    rust_binder: reject transaction sizes exceeding usize::MAX

Alice Ryhl <aliceryhl@google.com>
    rust_binder: clamp write_read buffer sizes to usize::MAX

Alice Ryhl <aliceryhl@google.com>
    rust_binder: read u64 pointer in BC_FREE_BUFFER

Alice Ryhl <aliceryhl@google.com>
    rust_binder: validate handle in get_node_info_from_ref()

Nguyen Le Duy <inguyen@fit.vut.cz>
    rust_binder: make work items of a deleted node a no-op

Alice Ryhl <aliceryhl@google.com>
    rust_binder: report EINVAL for unknown handles

Alice Ryhl <aliceryhl@google.com>
    rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY

Peder Bergan <peder.bergan@gmail.com>
    rust: bindgen: Preserve sched_statistics alignment

Jingyi Sun <1045704958@qq.com>
    sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Reject rq-lock-sensitive kfuncs from ops.sub_caps_updated()

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Enforce SCX_CAP_BASE in core-sched task selection

Andrea Righi <arighi@nvidia.com>
    sched_ext: Fix unbounded format string reads in the bstr kfuncs

Ridong Chen <chenridong@xiaomi.com>
    sched/isolation: Publish new HK_TYPE_DOMAIN cpumask under cpuset_mutex

Fernand Sieber <sieberf@amazon.com>
    sched/deadline: Clear stale rq->dl_server when core-sched replaces a pick

Fernand Sieber <sieberf@amazon.com>
    sched/deadline: Don't charge core-sched forced idle to the DL servers

Ibrahim Elshahed <lshahed@amazon.de>
    sched/core: Clear a stale rq->core_pick after dequeue

Ibrahim Elshahed <lshahed@amazon.de>
    sched/core: Don't take the idle fast path while the core is forced idle

Tao Cui <cuitao@kylinos.cn>
    sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Don't route tasks to SCX before __scx_enabled is fully patched

Martin Wetterwald <martin@wetterwald.eu>
    platform/raspberrypi: vchiq: register bus at subsys_initcall

Artem Utkin <thesame.personal@gmail.com>
    ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Mani Tofigh <mt4022@columbia.edu>
    btrfs: fix loss of fsynced file after link into new dir and unlink

Miroslav Cimerman <mc@raidlab.org>
    btrfs: zoned: skip missing devices when releasing active zone reservations

Boris Burkov <boris@bur.io>
    btrfs: fix double release of data space on failed direct IO COW write

Daniel Vacek <neelx@suse.com>
    btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Joseph Qi <joseph.qi@linux.alibaba.com>
    btrfs: don't wait for ordered extents in nowait buffered writes

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() for async commits

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() when committing

Qiliang Yuan <odys.yuan@gmail.com>
    jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan()

Zhang Yi <yi.zhang@huawei.com>
    ext4: add inode to orphan list before extent conversion

Yichong Chen <chenyichong@uniontech.com>
    ext4: fix the logical block counter overflow in indirect migration

Tal Zussman <tz2294@columbia.edu>
    ext4: don't advertise atomic writes for DAX inodes

Yichong Chen <chenyichong@uniontech.com>
    ext4: drop tmp inode ownership before migration cleanup

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when starting a fast commit

lty <781735889@qq.com>
    ext4: propagate errors from fast commit block cleanup

Tal Zussman <tz2294@columbia.edu>
    ext4: never fall back to buffered I/O for atomic direct writes

shuo chen <1289151713@qq.com>
    ext4: fix WARNING in ext4_journalled_invalidate_folio

lty <781735889@qq.com>
    ext4: propagate errors from fast commit i_blocks replay

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when initializing inode tables

lty <781735889@qq.com>
    ext4: propagate errors from fast commit bitmap rebuild

Matthias Goergens <matthias.goergens@gmail.com>
    ext4: drop extra ea_inode ref in cached-block reuse path

Yichong Chen <chenyichong@uniontech.com>
    ext4: don't free the tmp_inode tree after a partial migration swap

Lukas Czerner <lukas@czerner.cz>
    ext4: free fast commit replay state on failed mounts

Deepanshu Kartikey <kartikey406@gmail.com>
    ext4: add bounds check for e_value_offs in ext4_read_inline_data

Karl Mehltretter <kmehltretter@gmail.com>
    ext4: return an error when a journal block is not mapped

lty <781735889@qq.com>
    ext4: propagate errors from fast commit create replay

Baokun Li <libaokun@linux.alibaba.com>
    ext4: skip eof zeroing when the zero range covers the eof block

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    ext4: save converted extent before merging

Qiliang Yuan <odys.yuan@gmail.com>
    ext4: fix shrinker scan budget accounting in ext4_es_scan()

Tal Zussman <tz2294@columbia.edu>
    ext4: reject atomic writes on inodes that can't do direct I/O

Jan Kara <jack@suse.cz>
    ext4: Fix maximum orphan file size check

Tal Zussman <tz2294@columbia.edu>
    ext4: complete dropbehind writeback in task context

Fan Wu <fanwu01@zju.edu.cn>
    ext4: fix discard work use-after-free on failed mount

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

Pankaj Raghav <p.raghav@samsung.com>
    ext4: set awu_max_opt to awu_max

guolingxing <guolingxing@tju.edu.cn>
    ext4: fix buffer_head leak in ext4_ind_map_blocks() error path

Kaixuan Li <kaixuanli0131@gmail.com>
    ext4: don't read past the UAPI struct in GROUP_ADD

Lukas Czerner <lukas@czerner.cz>
    ext4: fix failed migrate freeing extent tree blocks

Jiaming Zhang <r772577952@gmail.com>
    ext4: clear in-inode xattr space before adding the first xattr

Ojaswin Mujoo <ojaswin@linux.ibm.com>
    ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()

guolingxing <guolingxing@tju.edu.cn>
    ext4: record writeback error when discarding pages on failed delalloc

guolingxing <guolingxing@tju.edu.cn>
    ext4: fix folio reference leak in mpage_submit_partial_folio()

Daejun Park <daejun7.park@samsung.com>
    ext4: track zeroed out blocks of unwritten extents for fast commit

Hengyu Liang <hengyul@cs.unc.edu>
    ext4: do not accept rec_len 0 for block sizes below 64k

Daejun Park <daejun7.park@samsung.com>
    ext4: don't cache unzeroed blocks as written after a failed zeroout

Hsiu-Hsien Lee <swinds24@gmail.com>
    ext4: don't fail journal recovery on an incomplete fast commit

Daejun Park <daejun7.park@samsung.com>
    ext4: skip holes when shrinking the extent tree in fast commit replay

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Don't allow unlocked kfuncs from ops.dump() and ops.init_cids()

guolingxing <guolingxing@tju.edu.cn>
    jbd2: check return value of blkdev_issue_flush() when checkpointing

Cheng-Yang Chou <yphbchou0911@gmail.com>
    sched_ext: Don't request private stacks the JIT can't provide

Daejun Park <daejun7.park@samsung.com>
    jbd2: don't start a fast commit while the journal is marked empty

Hengyu Liang <hengyul@cs.unc.edu>
    ext4: do not advance i_size on a buffered write that copied nothing

Hungyu Lin <dennylin0707@gmail.com>
    ext4: preserve force-fsck requests across unmount

Hengyu Liang <hengyul@cs.unc.edu>
    ext4: do not report inline conversion allocation failures as fs errors

Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
    ext4: validate inode block references during fast commit replay

guolingxing <guolingxing@tju.edu.cn>
    ext4: report unwritten extent conversion failures as writeback errors

Zhang Yi <yi.zhang@huawei.com>
    ext4: fix extent status cache clearing when truncating inline data

Hang Zhengyang <hang.zhengyang1010@gmail.com>
    sched_ext: Attach fair_server before tasks fall back to fair on disable

Peter Zijlstra <peterz@infradead.org>
    perf: Fix perf_remove_from_context() event scheduling

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: test emptying tree while RCU reading

Dimitris Charisis <dchar@cslab.ece.ntua.gr>
    test_maple_tree: test maple_range_64 node in RCU mode

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/execmem: handle potential allocation errors in the maple tree

SJ Park <sj@kernel.org>
    mm/internal: define mmdrop_async() out of CONFIG_MMU guard

David Carlier <devnexen@gmail.com>
    tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays

Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
    sched/fair: Fix h_nr_runnable leak in dequeue_hierarchy()

Cong Nguyen <congnt264@gmail.com>
    gpio: omap: do not unprepare the debounce clock twice on probe failure

Brian Norris <briannorris@chromium.org>
    tracing: Properly match strings that start with numbers

Wenwu Hou <hwenwur@gmail.com>
    tracing/hwlat: Do the latency calculations in nanoseconds

Pengfei Li <ljdlns1987@gmail.com>
    tracing: Wait for marker writers when copy_trace_marker is cleared

Kyle Zeng <kylebot@openai.com>
    tracing: Restrict perf filters that read kernel strings

Jaewon Jung <jaewon8868@gmail.com>
    tracing: Keep copying markers when one instance is stopped

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: shared-proxy: propagate -ENOTSUPP from .set_config()

Karl Mehltretter <kmehltretter@gmail.com>
    powerpc32/bpf: return false from bpf_jit_supports_fsession() on ppc32

Alexandre Mergnat <amergnat@baylibre.com>
    regulator: mt6363: Serialize BUCK_TOP key access

Takashi Iwai <tiwai@suse.de>
    ASoC: tas2781: Avoid possible zero-division

Carlos Song <carlos.song@nxp.com>
    spi: fsl-lpspi: expand FCR TWATER and RXWATER bit fields to 4 bits

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: zero the reply region of the argument buffer

Valerio Setti <vsetti@baylibre.com>
    ASoC: meson: gx-formatter: change stream lock from mutex to spinlock

Chris Mason <mason@kernel.org>
    tcp: bound the rto_min of a route in tcp_rto_min()

Chris Mason <mason@kernel.org>
    tcp: clamp the samples in tcp_rcv_rtt_update()

Chris Mason <mason@kernel.org>
    tcp: reject RTT samples from TSecr above 120 s

Chris Mason <mason@kernel.org>
    tcp: clamp RTT samples in tcp_rtt_estimator()

Chris Mason <mason@kernel.org>
    tcp: don't let __tcp_set_rto() return 0

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    ALSA: memalloc: Fix DMA allocation retry cleanup

Julius Bairaktaris <julius@bairaktaris.de>
    net: make room for the tunnel header in skb_segment_list()

Simon Schippers <simon.schippers@tu-dortmund.de>
    veth: wake the peer txq when deleting NAPI

Simon Schippers <simon.schippers@tu-dortmund.de>
    veth: wake a stopped peer txq beyond real_num_tx_queues

Jiawen Liu <1298662399@qq.com>
    gpio: omap: handle debounce clock preparation failure

Arvind Yadav <arvind.yadav@intel.com>
    drm/xe/irq: Always free requested IRQs on uninstall

Piotr Piórkowski <piotr.piorkowski@intel.com>
    drm/xe/guc: Reset TLB invalidation state in submit fini

Riana Tauro <riana.tauro@intel.com>
    drm/xe/ras: Treat non-fatal PCIe errors as recovered

Omar Ramadan <omar@blockcast.net>
    amt: create relay tunnels only from authenticated Updates

Omar Ramadan <omar@blockcast.net>
    amt: make pre-query report drops visible

Omar Ramadan <omar@blockcast.net>
    amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP

Omar Ramadan <omar@blockcast.net>
    amt: reject a gateway Query or Data from 0.0.0.0 before a relay is learned

Omar Ramadan <omar@blockcast.net>
    amt: fix use-after-free when a Membership Update re-arms a freed tunnel

Omar Ramadan <omar@blockcast.net>
    amt: stop receiving before amt_dev_stop() tears down its state

Alexey Charkov <alchark@gmail.com>
    net: via-rhine: Stop the NIC on platform device shutdown

Changyul Lee <lcy8047@gmail.com>
    net/mlx5e: Hold sync_lock while resetting VXLAN ports

Guangshuo Li <lgs201920130244@gmail.com>
    zonefs: check multiplication overflow in zonefs_fname_to_fno()

Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
    nbd: Reclassify sockets in the reconnect path

Gaurav Suman <gauravsuman007@gmail.com>
    ASoC: codecs: wcd934x: keep MCLK enabled so init writes reach the codec

Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
    ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate

Henry Zhang <henryzhang62@gmail.com>
    drm/vc4: dsi: Set the transfer result before completing the transfer

Joel Granados <joel.granados@kernel.org>
    sysctl: Do jiffy / ms conversion in ulong space

Henry Zhang <henryzhang62@gmail.com>
    drm/vc4: dsi: Register the PHY clock provider with devm

Michal Blaszczyk <michalblk@google.com>
    sched: Lift cgroup update locking to core to prevent CFS/SCX divergence

Tomeu Vizoso <tomeu@tomeuvizoso.net>
    accel/rocket: Fix up sched array handling on open and close

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    af_unix: Fix scm_stat.nr_fds leak in unix_dgram_disconnected().

Daniel Machon <daniel.machon@microchip.com>
    net: lan969x: fix RX ring stall on frames from inactive ports

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5: fix RX ring stall on frames from inactive ports

Gal Pressman <gal@nvidia.com>
    net/mlx5e: Fix XSK pool corruption when switching channels

Kalpesh Solanki <skalpesh942@gmail.com>
    tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Ali Tariq <alitariq45892@gmail.com>
    net: spacemit: Hold RTNL lock in emac_resume() and emac_suspend()

Ali Tariq <alitariq45892@gmail.com>
    net: spacemit: Fix TX timeout work deadlocking on itself

Wajeeh Atrash <atrwajee@amazon.com>
    net: ena: set admin device pointer before queue allocations

Avi Weiss <thnkslprpt@gmail.com>
    net: ena: avoid double-counting TX DMA mappings on failure

Maxime Chevallier <maxime.chevallier@bootlin.com>
    net: stmmac: Clear DMA errors for multi-channel interrupts

Dave Jiang <dave.jiang@intel.com>
    nvdimm/namespace: Nest mapping locks under the bus lock

Richard Cheng <icheng@nvidia.com>
    cxl/port: Fix endpoint RAS error unmasking

Alison Schofield <alison.schofield@intel.com>
    cxl/test: Free the decoder registry when cxl_test_init() fails

Triet Hoang <triet.hoang.dev@gmail.com>
    accel/rocket: Keep scheduler allocation in rocket_file_priv

Triet Hoang <triet.hoang.dev@gmail.com>
    accel/rocket: Check allocations before use

Michael McAllister <me@michaelmcallister.org>
    Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev

Jeremy Dean Clifton <deaner92@yahoo.com>
    Bluetooth: hci_sync: Disable connection works before draining

Jeremy Dean Clifton <deaner92@yahoo.com>
    Bluetooth: hci_conn: Free the unset handle when adding a connection fails

Hex Lindqvist <hex@freenixos.com>
    Bluetooth: btintel: Don't log unsupported debug features as an error

Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
    ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error

Shay Drory <shayd@nvidia.com>
    net/mlx5e: rep, Fix races between devcom PAIR event and uplink close

Jernej Skrabec <jernej.skrabec@gmail.com>
    regulator: axp20x: AXP313A: set ramp_delay

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: do not use the chained irqchip behind a sleeping bus

Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
    pinctrl: ocelot: use a raw spinlock for the GPIO regmap

Kalpesh Solanki <skalpesh942@gmail.com>
    bonding: reject IEEE 802.15.4 and 6LoWPAN devices in bond_enslave

Arnav Kapoor <kapoorarnav43@gmail.com>
    ALSA: hda/realtek: Don't apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL

Gu Bin <gubin@cmss.chinamobile.com>
    tools: gpio: gpio-watch: do not clobber errno on read error

Shay Drory <shayd@nvidia.com>
    net/mlx5: IFC, enlarge active_port field to support 8 port LAG

Dan Carpenter <error27@gmail.com>
    drm/vmwgfx: Fix NULL vs error pointer bug in vmw_prime_import_sg_table()

Xin Long <lucien.xin@gmail.com>
    sctp: validate SACK pull length against chunk length, not skb length

Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
    virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    team: validate the length of U32 and S32 option data

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    net: dcb: flush rewrite table on device unregister

Hangbin Liu <liuhangbin@kylinos.cn>
    ipv6: ioam6: do not modify shared tuninfo eh.nexthdr

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: re-base EST after PTP settime64

Alison Schofield <alison.schofield@intel.com>
    cxl/region: Reject a repeat write of an endpoint decoder to targetN

Davidlohr Bueso <dave@stgolabs.net>
    cxl/region: Restore a target's position from its slot after sorting

Ben Grisdale <bengris32@protonmail.ch>
    regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge

Richard Fitzgerald <rf@opensource.cirrus.com>
    ASoC: cs35l56: Fix unwanted writes to ASP config registers

Richard Fitzgerald <rf@opensource.cirrus.com>
    ASoC: cs35l56: Only write ASP1TXn registers when widget is powered-up

Valerio Setti <vsetti@baylibre.com>
    ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Ian Forbes <ian.forbes@broadcom.com>
    drm/vmwgfx: Check whether CRTC is active when updating planes

Ian Forbes <ian.forbes@broadcom.com>
    drm/vmwgfx: Never destroy STDU zero's Screen Target

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Piyus Kedia <piyus@iiitd.ac.in>
    Bluetooth: L2CAP: clear the SDU before the receive callback

Sinan Turunc <enscrpt@pm.me>
    ALSA: usx2y: Account for every period a URB completes

Sinan Turunc <enscrpt@pm.me>
    ALSA: usx2y: Count completions apart from the URB array length

Platon Miller <platon.ksenzenkokk@gmail.com>
    nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: reject invalid write-protect feature values

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: clean up DH group state on initialization failure

Günther Noack <gnoack3000@gmail.com>
    landlock: Clarify implicit handling of LANDLOCK_ACCESS_FS_REFER

Marek Vasut <marek.vasut+renesas@mailbox.org>
    ALSA: doc: cs35l56: Point to kernel.org firmware repository

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    ALSA: compress: Set metadata_set only after successful callback

Jiaxing Hu <gahing@gahingwoo.com>
    accel/rocket: let the core suspend after a reset

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-pool: decrypt pages before creating the shared remap

Jiaxing Hu <gahing@gahingwoo.com>
    accel/rocket: wait for a running IRQ handler before resetting a core

Jiaxing Hu <gahing@gahingwoo.com>
    accel/rocket: take the completion register writes under job_lock

Igor Paunovic <royalnet026@gmail.com>
    accel/rocket: request the core clocks by name

Haoming Gao <Naixumogu@whut.edu.cn>
    accel/rocket: publish read fences for input buffers

Chaoyi Chen <chaoyi.chen@rock-chips.com>
    accel/rocket: Fix the extra iommu_group_get call in rocket_job_handle_irq

Igor Paunovic <royalnet026@gmail.com>
    accel/rocket: release the shared device's devres on teardown

Luigi Santivetti <luigi.santivetti@imgtec.com>
    drm/imagination: use appropriate poll function for non-iomem

Julian Anastasov <ja@ssi.bg>
    ipvs: do not create conns from packets with port 0

Julian Anastasov <ja@ssi.bg>
    ipvs: update flags and seqs in backup server under lock

Shao Mingyin <shao.mingyin@zte.com.cn>
    ublk: validate all parameters for zoned devices

Henry Martin <bsdhenrymartin@gmail.com>
    bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Sergei Nizovtsev <snizovtsev@cloudlinux.com>
    bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
    accel/qaic: Harden checks in BO execute and wait IOCTLs

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: map the schmitt trigger enable to its SCMI type

Keegan Freyhof <keegan.freyhof@broadcom.com>
    bnxt_en: Wait for the PF in bnxt_resume()

Keegan Freyhof <keegan.freyhof@broadcom.com>
    bnxt_en: Map HWRM_ERR_CODE_PF_UNAVAILABLE to -ECOMM

Emil Tsalapatis <emil@etsalapatis.com>
    bpf: Use dedicated workqueue for freeing BPF programs

Bo Cao <treebacker@foxmail.com>
    bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Amir Abudubai <amirabudubai@gmail.com>
    Bluetooth: L2CAP: Fix size check for receive buffer space

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Drop the command's sk reference

Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
    Bluetooth: btintel_pcie: Fix SCP DBGC base address

Chun-Yi Lee <jlee@suse.com>
    Bluetooth: SMP: Fail if local and remote public key X coords match

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_event: Find the owner of a terminated adv set

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_core: Add hci_free_adv_instance()

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Remove an advertising set by its handle

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Set random address on the set's handle

Shay Drory <shayd@nvidia.com>
    RDMA/mlx5: Add missing error flow in mlx5_ib_set_vport_rep

Mohammad Shahid <mdshahid03@gmail.com>
    powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation

Sasha Levin <sashal@kernel.org>
    selftests/powerpc: override EMIT_TESTS instead of the emit_tests rule

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: vhci: Serialize packet reception with device creation

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: vhci: Flush suspend work after removing debugfs

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_conn: Initialize the device before hash insertion

Joas Antonio dos Santos <joasantonio108@gmail.com>
    Bluetooth: L2CAP: validate MPS and MTU in ECRED connection response

Christian Zigotzky A-EON Open Source <info@xenosoft.de>
    powerpc/pasemi: Defer Nemo IRQ initialization

Chris Mason <mason@kernel.org>
    iomap: don't punch delalloc under a dirty EOF block

Nickolai Zeldovich <nickolai@csail.mit.edu>
    xarray: clear the new head's parent before freeing the old head

Paul Moses <p@1g4.org>
    perf record: Skip affinity for per-thread mmap buffers

Joonhoe Kim <26rote@gmail.com>
    scsi: ufs: qcom: Reprogram ESI after a host controller reset

Kiwoong Kim <kwmad.kim@samsung.com>
    scsi: ufs: mcq: Poll OCS after sq cleanup for device management commands

Kiwoong Kim <kwmad.kim@samsung.com>
    scsi: ufs: core: Skip ABORT TASK for device management commands

Ian Rogers <irogers@google.com>
    perf jevents: Don't encode MSRs with no value

James Clark <james.clark@linaro.org>
    perf test probe_vfs_getname: Fix missing debuginfo detection

Ian Rogers <irogers@google.com>
    perf test probe_vfs_getname: Scope probe name to PID and make non-exclusive

Ian Rogers <irogers@google.com>
    perf test probe_vfs_getname: Also look for the probe line in do_getname()

James Clark <james.clark@linaro.org>
    perf test: Remove redundant shellcheck source paths

TAKANO Mitsuhiro <takano32@gmail.com>
    perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT

Gu Bin <gubin@cmss.chinamobile.com>
    perf hist: Fix branch_info index for sample weight

Li RongQing <lirongqing@baidu.com>
    perf intel-bts: Free the old snapshot reference array after growing it

Li RongQing <lirongqing@baidu.com>
    perf intel-pt: Free the old snapshot reference array after growing it

Li RongQing <lirongqing@baidu.com>
    perf kvm: Fix arm64 VM-exit duration accounting

Andrew Stellman <astellman@stellman-greene.com>
    nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

Avi Weiss <thnkslprpt@gmail.com>
    nvme-tcp: wait for in-flight TLS handshake callback

Yuho Choi <oss.patchbox@gmail.com>
    nvme-pci: shut down the controller if disabling the HMB fails on suspend

Nickolai Zeldovich <nickolai@csail.mit.edu>
    riscv: mm: Define PAGE_KERNEL_RO

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/uverbs: Zero the QP attrs in ib_uverbs_query_qp

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    pinctrl: realtek: Write the encoded slew rate value

Dongdong Hao <doubled@leap-io-kernel.com>
    scsi: leapraid: Fix init_cmd_priv error handling

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Clear the end mark of elements added by push and pop

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Keep the rest of the cork after a redirect

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Check that the redirected message is the cork

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Clear the redirect target before the sk_msg prog runs

Chris Mason <mason@kernel.org>
    bpf, sockmap: Don't copy 0 bytes into a full cork

Chris Mason <mason@kernel.org>
    bpf, sockmap: Reset the copy position when corking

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

James Houghton <jthoughton@google.com>
    scsi: bsg: Don't copy sense data to user memory when canceled

Miklos Szeredi <mszeredi@redhat.com>
    selftests/fuse: test post-EOF page zeroing on copy_file_range()

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Do not change mr->pd in driver during rereg_mr

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Check MR contiguity before PBLE alloc

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

Jacob Moroni <jmoroni@google.com>
    RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Fix paged PBLE and virtual AEQ for PAGE_SIZE > 4K

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Fix FRWR logic for PAGE_SIZE > 4K

Selvin Xavier <selvin.xavier@broadcom.com>
    RDMA/bnxt_re: Bound FRMR page list by max_num_sg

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

Sun Yuechi <sunyuechi@iscas.ac.cn>
    PCI: Ignore Immediate Readiness on Samsung PM9D3a NVMe

Loic Poulain <loic.poulain@oss.qualcomm.com>
    iio: adc: qcom-spmi-adc5-gen3: Reuse IIO device ID for ADC_TM aux device

Daniel Schaefer <dhs@frame.work>
    iio: light: hid-sensor-als: Don't read past the end of short fields

David Carlier <devnexen@gmail.com>
    iio: dac: mcp47feb02: reject out-of-range raw values

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: adc: mcp3564: reject devices without match data

Arka Mondal <arka@arkamondal.net>
    iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE

Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
    iio: accel: adxl345: select IIO_BUFFER and IIO_KFIFO_BUF

Joonhoe Kim <26rote@gmail.com>
    pinctrl: qcom: kaanapali: add the I2C strong pull-up bit

Adriana Kobylak <anoo@us.ibm.com>
    tools/bootconfig: Makefile: Create destination directory

Francesco Valla <francesco@valla.it>
    spi: virtio: fix DMA alignment

Vincent Donnefort <vdonnefort@google.com>
    tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused

Tomasz Figa <tfiga@chromium.org>
    media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path

Tomasz Figa <tfiga@chromium.org>
    media: videobuf2: Attach deduplicated DMA-buf using maximum plane length

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: fix possible race for reserved_active_zones

Filipe Manana <fdmanana@suse.com>
    btrfs: fix zeroing tail of copied inline extent when reflinking

Kwonyong Lee (Null2Root) <larips950@gmail.com>
    perf: Fix use-after-free read of ctx->task in event_function_call()

Weiming Shi <bestswngs@gmail.com>
    perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

Qing Wang <wangqing7171@gmail.com>
    perf/core: Preserve parent lost counts in inherited group reads

Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
    fou: unclone skb before changing the outer header on receive

Kyuwon Cho <kyuwon.cho@skku.edu>
    sctp: use GFP_ATOMIC for ASCONF primitives

Petr Oros <poros@redhat.com>
    ice: skip the SW pin description on boards with generic DPLL pins

Petr Oros <poros@redhat.com>
    ice: fix DPLL registration on boards without the SMA clock mux

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: reject SYN sent from a connection-oriented socket to a datagram server

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: reject implicit connection using service-range sent from connection-oriented socket

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu

Antoine Tenart <atenart@kernel.org>
    tracing/probes: Fix race between probe execution and event file removal

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: check the monitor record length before reading it

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: fix memory leak on error path in tipc_mcast_xmit()

Andrea Mayer <andrea.mayer@uniroma2.it>
    ipv6: rpl: unclone the skb before modifying the packet

Andrea Mayer <andrea.mayer@uniroma2.it>
    ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()

Piotr Piórkowski <piotr.piorkowski@intel.com>
    drm/xe/guc: Don't send the multi-queue disable KLV to the media GT

Tomasz Lis <tomasz.lis@intel.com>
    drm/xe: Delay preempt fence retries during VF migration recovery

Zhenwen Liang <zhenwenliang@google.com>
    tracing: Order var_set against the variable value in tracing_map

Andrea Parri <parri.andrea@gmail.com>
    tracepoint: Defer static call switching for faultable tracepoints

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

Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
    net: update RX queue kobjects during device unregistration

Joe Damato <joe@dama.to>
    bnxt_en: refuse to open a device with stopped DMA

Joe Damato <joe@dama.to>
    bnxt_en: stop DMA before releasing rings the firmware did not free

Joe Damato <joe@dama.to>
    bnxt_en: check HWRM response if completion never arrives

Joe Damato <joe@dama.to>
    bnxt_en: return the RING_FREE status to callers

Pengpeng Hou <hppiscas@163.com>
    drm/stm: select REGMAP_MMIO

Sungwoo Kim <iam@sung-woo.kim>
    ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Przemek Kitszel <przemyslaw.kitszel@intel.com>
    ice: lock VF config while changing its MSI-X vector count

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/guc: Reject unsolicited deregister-done G2H

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/guc: Range check GuC-provided engine class and instance

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/pmu: Use a delayed wakeref put in get_rc6()

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5/lan969x: don't report host FDB entries to the bridge

Rongguang Wei <weirongguang@kylinos.cn>
    tun: keep the socket filter on the device

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't queue skb to listener's backlog.

Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
    net: pse-pd: tps23881: Fix FOLDBACK register access width

James Clark <jjc@jclark.com>
    net: stmmac: xgmac: fix disabling flexible PPS output

James Sawyer <james@jamessawyer.co.uk>
    ipv4: do not trust ICMP-locked PMTU while forwarding

Li RongQing <lirongqing@baidu.com>
    ice: Fix uninitialized ndlist in ice_lag_rebuild()

Kyuwon Cho <kyuwoncho18@gmail.com>
    gtp: don't account echo responses to the ingress device

Uri Dar <udar@nvidia.com>
    net/mlx5: Enter error state on surprise removal

Suyuan Wang <stevewong@hust.edu.cn>
    i2c: sh_mobile: Disable runtime PM on probe failure

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nf_conntrack_reasm: do not set transport header to fragment header

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nf_conntrack_reasm: Implement limits on extension header parsing

Junyoung Jang <graypanda.inzag@gmail.com>
    netfilter: nfnetlink_queue: drain cleanup work on netns exit

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup/freezer: test the freeze trap bit under siglock

Zinan Zhou <zinan@mieulab.com>
    drm/meson: constrain the DW-HDMI regmap range

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Reject extra positional operands

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Preserve arrays starting with an empty value

Icenowy Zheng <zhengxingda@iscas.ac.cn>
    drm/verisilicon: nuke planes' atomic_disable hooks

Icenowy Zheng <zhengxingda@iscas.ac.cn>
    drm/verisilicon: check old state CRTC in plane atomic_disable

Icenowy Zheng <zhengxingda@iscas.ac.cn>
    drm/verisilicon: nuke planes' atomic_enable hooks

Joey Lu <a0987203069@gmail.com>
    drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Icenowy Zheng <zhengxingda@iscas.ac.cn>
    drm/verisilicon: disable the output before enabling it

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_ocf: Fix calculation GDS values length

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_tty: Bail out on invalid GDS entry

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp: Bail out on invalid GDS entry

K Prateek Nayak <kprateek.nayak@amd.com>
    sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick

Melissa Wen <mwen@igalia.com>
    drm/atomic: reject colorop property changes in async flips

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: mxs: Fix potential stale handler on probe failure

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Correct wscale mismatch in tcp_acceptable_seq().

Dickson Wu <dickson.wu@certik.com>
    tls: avoid recursion in tls_rx_rec_wait()

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: prepare the virtio header before reserving an RX frame

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: Fix channel stall after NAPI moves to another CPU

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Skip active TFO blackhole detection for passive sockets.

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: retry request submission from the worker on -ENOMEM

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: don't abort DAX removemapping on allocation failure

Lorenzo Golluscio <gollusciolorenzo@gmail.com>
    ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Chen Yu <yu.c.chen@intel.com>
    sched/fair: Expand SIS_UTIL scan depth for small LLC system

Chuyi Zhou <zhouchuyi@bytedance.com>
    sched/fair: Use the task's cfs_rq for PELT on delayed wakeup

K Prateek Nayak <kprateek.nayak@amd.com>
    sched/fair: Avoid transient double accounting for delayed tasks

Dario Binacchi <dario.binacchi@amarulasolutions.com>
    drm/stm: ltdc: create blend mode property

Lee Shawn C <shawn.c.lee@intel.com>
    drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending stream messages

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending IO messages

Hanson Wang <hanson.wang@ugreen.com>
    drm/i915/display: Refresh global state after non-atomic sanitization

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Acknowledge the NQ before completing NAPI

Zxyan Zhu <zxyan0222@gmail.com>
    net: stmmac: remove STMMAC_DOWN

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip6_gre: return the full header length from ip6gre_header()

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip6_gre: clear the optional GRE fields in ip6gre_header()

Kyuwon Cho <kyuwoncho18@gmail.com>
    ip_gre: clear the optional GRE fields in ipgre_header()

Artur Kowalski <arturkow2000@gmail.com>
    soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Avi Weiss <thnkslprpt@gmail.com>
    uprobes: avoid postponing return-probe SRCU lease expiration

Lukas Herbolt <lherbolt@redhat.com>
    scsi: target: core: Keep Block Limits VPD page 64 bytes without atomic writes

Dragos Tatulea <dtatulea@nvidia.com>
    net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    rds: free zerocopy cookies when the socket is destroyed

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Fix reqsk abort condition on ICMP errors.

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().

David Westen <davidlwesten@gmail.com>
    net: wwan: iosm: return the callback result of synchronous tasks

Bobby Eshleman <bobbyeshleman@meta.com>
    vsock: only undo SS_CONNECTING when connect() fails

Yifan Feng <evanfengff@gmail.com>
    erofs: keep the current mount options on remount

Risto Pajula <or.pajula@gmail.com>
    drm/nouveau/fifo: use global nonstall event on legacy FIFO

Jinke Han <jinkehan@didiglobal.com>
    x86/kprobes: Fix boundary check in insn_jump_into_range()

Bart Van Assche <bvanassche@acm.org>
    locking/rwlock: Pass rwlock to __acquire*() and __release*()

Pufan Jin <cyan2254650260@gmail.com>
    drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Heiko Carstens <hca@linux.ibm.com>
    s390/mm: Skip holes in identity mapping in set_memory()

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Create IPsec flow counters once per SA

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Serialize IPsec netevent MAC snapshots

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Copy back only replay_esn after an IPsec ESN update

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Drain pending hardware event work before freeing IPsec SA

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Fix IPsec SA modify/stats update race

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Stop counting packets dropped by IPsec RX SA rules

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH

Mohammad Shahid <mdshahid03@gmail.com>
    tcp: fix division by zero in tcp_cong_avoid_ai()

Yifei Sun <yifei.sun@inria.fr>
    ipv4: keep scanning the leaf when a nexthop object is unusable

Changyul Lee <lcy8047@gmail.com>
    slimbus: messaging: hold lock until transaction is completed

Tao Zou <zoutao@linux.alibaba.com>
    scsi: target: tcmu: Fix inode use-after-free in global data block pool

Jacob Keller <jacob.e.keller@intel.com>
    ice: fix computation of ETF timestamps for E830

Grzegorz Nitka <grzegorz.nitka@intel.com>
    ice: remove redundant cross-timestamp PTP command

Maciek Machnikowski <maciej.machnikowski@intel.com>
    ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Jon Hunter <jonathanh@nvidia.com>
    usb: xhci: tegra: Fix missing semi-colon

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: check for halted host before accessing virt devices in xhci_check_args()

Liyin Zhang <liyin.zhang.cn@windriver.com>
    spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Gou Hao <gouhao@uniontech.com>
    erofs: reject turning inode_share on during remount

Mike Rapoport (Microsoft) <rppt@kernel.org>
    s390/kdump: Write protect the crash kernel memory by its virtual address

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Kyuwon Cho <kyuwoncho18@gmail.com>
    wifi: mac80211: clear the MBSSID options when starting an AP fails

Kyuwon Cho <kyuwoncho18@gmail.com>
    wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA

Ian Rogers <irogers@google.com>
    wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver

Ian Rogers <irogers@google.com>
    wifi: mac80211: Return 0 from ieee80211_reconfig_nan_offload_de()

Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
    wifi: mac80211: Handle AP_VLAN in station link changes

Felix Fietkau <nbd@nbd.name>
    wifi: mac80211: reject a monitor channel without a running interface

Felix Fietkau <nbd@nbd.name>
    wifi: mac80211: remove real monitors from the driver on suspend

Felix Fietkau <nbd@nbd.name>
    wifi: mac80211: release monitor channels on suspend

Felix Fietkau <nbd@nbd.name>
    wifi: mac80211: keep the monitor chanreq empty without a channel

Eduard Zateev <hackerowskiy@gmail.com>
    wifi: mac80211: use owner vif for AP VLAN station TXQs

MD Danish Anwar <danishanwar@ti.com>
    arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Francesco Dolcini <francesco.dolcini@toradex.com>
    arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled

Francesco Dolcini <francesco.dolcini@toradex.com>
    arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled

Viktor Korsnes <viktor.korsnes@remarkable.no>
    wifi: nxpwifi: add missing header to HOST_CMD_CFG_DATA

Viktor Korsnes <viktor.korsnes@remarkable.no>
    wifi: nxpwifi: fix hex parsing in nxpwifi_parse_cal_cfg()

Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
    firmware: qcom: pas_tee: handle a NULL resource table

Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
    arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp

Jianping Li <jianping.li@oss.qualcomm.com>
    arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map

Jianping Li <jianping.li@oss.qualcomm.com>
    arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map

Jianping Li <jianping.li@oss.qualcomm.com>
    arm64: dts: qcom: glymur: Make the ADSP remote heap no-map

Jianping Li <jianping.li@oss.qualcomm.com>
    arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map

Benjamin Kelenyi <benjamin@wendy.sh>
    arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Jianping Li <jianping.li@oss.qualcomm.com>
    arm64: dts: qcom: talos: Make the ADSP remote heap no-map

HyeongJun An <sammiee5311@gmail.com>
    tee: qcomtee: user: check the parameter count from the supplicant

Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
    tee: optee: allocate a bitmap for all valid notification keys

Sven Eckelmann <sven@narfation.org>
    batman-adv: clear skbuff timestamp on send

Jens Axboe <axboe@kernel.dk>
    io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart <ts@perfloop.ai>
    io_uring/net: recheck buffer exhaustion after bundled receives

Jens Axboe <axboe@kernel.dk>
    io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop

Jens Axboe <axboe@kernel.dk>
    io_uring/bpf-ops: only let the registering link unregister

Mario Limonciello <mario.limonciello@amd.com>
    drm/amd: Select the firmware signing scheme the PSP reports

Suresh Guttula <suresh.guttula@amd.com>
    drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD

Suresh Guttula <suresh.guttula@amd.com>
    drm/amdgpu: bypass IMU ucode loading for GC 11 APU

Ovidiu Bunea <ovidiu.bunea@amd.com>
    drm/amd/display: Add support for more PSP footer sizes

ZhaoJinming <zhaojinming@uniontech.com>
    Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Tejun Heo <tj@kernel.org>
    workqueue: Fix drain_workqueue() missing work items chained across pwqs

Hao Tan <guwolf@guwolf.com>
    wifi: rtw89: coex: Disable pre-AGC for out-of-band links

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Reload MMU on *every* page pre-fault attempt/iteration


-------------

Diffstat:

 Documentation/admin-guide/kernel-parameters.txt    |   2 +-
 Documentation/bpf/map_sockmap.rst                  |   4 +-
 Documentation/hwmon/yogafan.rst                    |  50 +-
 Documentation/networking/can.rst                   |  16 +-
 .../ethernet/mellanox/mlx5/counters.rst            |   7 +-
 Documentation/security/keys/core.rst               |   7 +-
 Documentation/sound/codecs/cs35l56.rst             |   2 +-
 Documentation/userspace-api/landlock.rst           |   3 +
 Documentation/watchdog/watchdog-parameters.rst     |   7 -
 Makefile                                           |   4 +-
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts     |   4 +
 arch/arm/boot/dts/samsung/exynos4210-trats.dts     |  16 +-
 .../boot/dts/samsung/exynos4210-universal_c210.dts |  18 +-
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi   |   1 +
 arch/arm64/boot/dts/nvidia/tegra194.dtsi           |   3 +
 arch/arm64/boot/dts/nvidia/tegra210.dtsi           |   1 +
 arch/arm64/boot/dts/qcom/agatti.dtsi               |   2 +-
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  14 +-
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |   2 +-
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |   2 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |   2 +-
 arch/arm64/boot/dts/qcom/talos.dtsi                |   2 +-
 arch/arm64/boot/dts/ti/k3-am69-aquila-clover.dts   |   2 +
 arch/arm64/boot/dts/ti/k3-am69-aquila-dev.dts      |   2 +
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts            |   2 +-
 arch/arm64/include/asm/kernel-pgtable.h            |  13 +-
 arch/arm64/include/asm/module.h                    |   3 +
 arch/arm64/kernel/image-vars.h                     |  11 -
 arch/arm64/kernel/module-plts.c                    |  23 +-
 arch/arm64/kernel/module.c                         |  59 +-
 arch/arm64/kernel/pi/map_kernel.c                  |   1 +
 arch/arm64/mm/fixmap.c                             |  17 +-
 arch/arm64/mm/proc.S                               |   1 +
 arch/parisc/boot/compressed/vmlinux.lds.S          |   3 +
 arch/parisc/include/asm/uaccess.h                  |   5 +-
 arch/parisc/kernel/smp.c                           |  11 +-
 arch/parisc/kernel/traps.c                         |   2 +-
 arch/parisc/kernel/unaligned.c                     |   2 +-
 arch/parisc/kernel/unwind.c                        |  17 +
 arch/powerpc/net/bpf_jit_comp.c                    |   2 +-
 arch/powerpc/perf/vpa-dtl.c                        |   2 +-
 arch/powerpc/platforms/pasemi/pasemi.h             |   6 +
 arch/powerpc/platforms/pasemi/pci.c                |   5 +
 arch/powerpc/platforms/pasemi/setup.c              |  12 +-
 arch/riscv/include/asm/pgtable.h                   |   1 +
 arch/s390/kernel/machine_kexec.c                   |   7 +-
 arch/s390/mm/pageattr.c                            |  53 +-
 arch/x86/Makefile                                  |   2 +-
 arch/x86/kernel/kprobes/opt.c                      |   2 +-
 arch/x86/kvm/mmu/mmu.c                             |  12 +-
 crypto/aes.c                                       |  17 +
 drivers/accel/qaic/qaic_data.c                     |  16 +
 drivers/accel/rocket/rocket_core.c                 |   4 +
 drivers/accel/rocket/rocket_core.h                 |  10 +-
 drivers/accel/rocket/rocket_drv.c                  |   8 +
 drivers/accel/rocket/rocket_drv.h                  |   1 +
 drivers/accel/rocket/rocket_job.c                  |  57 +-
 drivers/android/binder/error.rs                    |   6 +-
 drivers/android/binder/node.rs                     |  50 +-
 drivers/android/binder/process.rs                  |  15 +-
 drivers/android/binder/rust_binder_main.rs         |   5 +
 drivers/android/binder/thread.rs                   |  26 +-
 drivers/ata/ahci.c                                 |  18 -
 drivers/ata/libata-core.c                          |   4 +-
 drivers/block/nbd.c                                |   1 +
 drivers/block/ublk_drv.c                           |  10 +-
 drivers/bluetooth/btintel.c                        |  11 +-
 drivers/bluetooth/btintel_pcie.h                   |   2 +-
 drivers/bluetooth/btrtl.c                          |   9 +-
 drivers/bluetooth/hci_mrvl.c                       |  14 -
 drivers/bluetooth/hci_qca.c                        |  33 +-
 drivers/bluetooth/hci_serdev.c                     |  89 ++-
 drivers/bluetooth/hci_vhci.c                       |   5 +
 drivers/clk/samsung/clk-exynos-audss.c             |  33 +-
 drivers/clk/samsung/clk-exynos5-subcmu.c           |  27 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |  10 +-
 drivers/cxl/core/region.c                          |  11 +-
 drivers/cxl/port.c                                 |  16 +-
 drivers/dma-buf/dma-fence.c                        |   9 +
 drivers/edac/versalnet_edac.c                      |  55 +-
 drivers/firewire/core-device.c                     |   2 +-
 drivers/firewire/core-iso.c                        |  13 +-
 drivers/firewire/ohci.c                            |  10 +-
 drivers/firmware/efi/efi-pstore.c                  |  39 +-
 drivers/firmware/efi/efi.c                         |   6 +-
 drivers/firmware/efi/libstub/arm64.c               |   1 +
 drivers/firmware/efi/vars.c                        |   4 +-
 drivers/firmware/qcom/qcom_pas_tee.c               |   5 +-
 drivers/firmware/stratix10-svc.c                   |   3 +-
 drivers/gpio/gpio-arizona.c                        |   3 +-
 drivers/gpio/gpio-cadence.c                        |   6 +-
 drivers/gpio/gpio-cros-ec.c                        |  26 +-
 drivers/gpio/gpio-mpsse.c                          |  33 +-
 drivers/gpio/gpio-mvebu.c                          | 182 +++---
 drivers/gpio/gpio-mxs.c                            |   8 +-
 drivers/gpio/gpio-omap.c                           |  12 +-
 drivers/gpio/gpio-pca953x.c                        |  21 +-
 drivers/gpio/gpio-shared-proxy.c                   |   2 +-
 drivers/gpio/gpio-tps6586x.c                       |   3 +-
 drivers/gpio/gpio-tps65910.c                       |   3 +-
 drivers/gpio/gpio-twl6040.c                        |   3 +-
 drivers/gpio/gpio-virtuser.c                       |   4 +-
 drivers/gpio/gpio-wm831x.c                         |   3 +-
 drivers/gpio/gpiolib-cdev.c                        | 158 +++--
 drivers/gpio/gpiolib-of.c                          |  10 +-
 drivers/gpio/gpiolib-of.h                          |  15 +-
 drivers/gpio/gpiolib-sysfs.c                       |   1 +
 drivers/gpio/gpiolib.c                             |  42 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |   7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   |   3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c           |  42 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  94 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  32 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c          |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |  10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |  20 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c            |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c            |  30 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h            |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |  25 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h           |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |   9 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c          |  35 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h          |   9 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c            |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             | 203 ++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  32 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |   3 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |  30 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |  81 +--
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              | 111 +++-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c             |  29 +-
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |   4 +-
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c             |   8 +
 drivers/gpu/drm/amd/amdgpu/nbio_v2_3.c             |   4 +-
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.c             |  47 ++
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.h             |   1 +
 drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c             |   2 +
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.h              |  22 +
 drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c              |   5 +-
 drivers/gpu/drm/amd/amdgpu/vpe_v6_1.c              |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |  18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c             |   4 +-
 .../amd/amdkfd/kfd_device_queue_manager_v12_1.c    |  18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            | 122 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  21 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c |   1 +
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   5 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |  60 +-
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |   3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  57 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h               |   4 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |   3 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c |   2 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.h |   2 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |  17 +
 drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c  |   2 +
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c  |   4 +
 drivers/gpu/drm/amd/display/dc/dc_hw_types.h       |   2 +
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c |  42 +-
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.h |   6 +
 .../drm/amd/display/dc/dce110/dce110_mem_input_v.c |   1 +
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   7 +-
 .../gpu/drm/amd/display/dc/dpp/dcn10/dcn10_dpp.c   |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn20/dcn20_dpp.c   |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn201/dcn201_dpp.c |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn30/dcn30_dpp.c   |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn401/dcn401_dpp.c |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn42/dcn42_dpp.c   |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.c   |   3 +
 .../gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c   |   3 +
 .../drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c |   1 +
 .../drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c |   1 +
 .../amd/display/dc/hubbub/dcn401/dcn401_hubbub.c   |   1 +
 .../gpu/drm/amd/display/dc/hubp/dcn10/dcn10_hubp.c |   4 +
 .../gpu/drm/amd/display/dc/hubp/dcn20/dcn20_hubp.c |   4 +
 .../gpu/drm/amd/display/dc/hubp/dcn35/dcn35_hubp.c |   4 +
 .../gpu/drm/amd/display/dc/hubp/dcn42/dcn42_hubp.c |   4 +
 .../gpu/drm/amd/display/dc/hubp/dcn50/dcn50_hubp.c |   4 +
 .../gpu/drm/amd/display/dc/hwss/dce/dce_hwseq.c    |   1 +
 .../drm/amd/display/dc/hwss/dce110/dce110_hwseq.c  |   1 +
 .../gpu/drm/amd/display/dc/link/link_detection.c   |  15 +-
 .../amd/display/dc/link/protocols/link_hdmi_frl.c  |   4 +
 .../gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c |   4 +
 .../drm/amd/display/dc/optc/dcn314/dcn314_optc.c   |   4 +
 .../gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c |   4 +
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h        |   2 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c    |  41 +-
 .../gpu/drm/amd/display/modules/inc/mod_power.h    |   1 +
 .../drm/amd/display/modules/power/power_replay.c   |   1 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c                |  21 +-
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h            |   2 +-
 drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c          |  39 +-
 drivers/gpu/drm/ast/Kconfig                        |   9 +
 drivers/gpu/drm/ast/ast_mm.c                       |  13 +
 drivers/gpu/drm/drm_atomic_uapi.c                  |   8 +
 drivers/gpu/drm/drm_edid.c                         |   8 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c              |  26 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |   6 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |  15 +-
 drivers/gpu/drm/i915/display/intel_bios.c          |   5 +
 drivers/gpu/drm/i915/display/intel_dp.c            |  12 +-
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |  23 +-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  16 +-
 drivers/gpu/drm/i915/display/intel_hdmi.c          |  17 +-
 drivers/gpu/drm/i915/display/intel_initial_plane.c |   4 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |  24 +-
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |   1 +
 drivers/gpu/drm/i915/display/intel_pps.c           |  59 +-
 drivers/gpu/drm/i915/display/intel_pps.h           |   2 +-
 drivers/gpu/drm/i915/display/intel_quirks.c        |  14 +
 drivers/gpu/drm/i915/display/intel_quirks.h        |   1 +
 drivers/gpu/drm/i915/display/intel_vdsc.c          |  10 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          | 111 ++--
 drivers/gpu/drm/i915/gt/intel_gt_pm.h              |  24 +
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |  31 +-
 drivers/gpu/drm/i915/i915_pmu.c                    |  11 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 drivers/gpu/drm/imagination/pvr_hwrt.c             |   2 +
 drivers/gpu/drm/imagination/pvr_hwrt.h             |   2 +-
 drivers/gpu/drm/imagination/pvr_power.c            |   3 +-
 .../gpu/drm/imagination/pvr_rogue_fwif_client.h    |   2 +-
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   1 -
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |  11 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |   4 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  20 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h              |   1 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |   2 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c              |   2 +-
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c          |  37 +-
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c          |  11 +-
 drivers/gpu/drm/msm/msm_gpu.h                      |  24 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |   3 +-
 drivers/gpu/drm/msm/msm_submitqueue.c              |  11 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml  |   1 +
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   4 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c    |  10 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c   |   3 +-
 drivers/gpu/drm/radeon/radeon_bios.c               |  40 +-
 drivers/gpu/drm/scheduler/sched_main.c             |  15 +-
 drivers/gpu/drm/stm/Kconfig                        |   1 +
 drivers/gpu/drm/stm/ltdc.c                         |   1 +
 drivers/gpu/drm/ttm/ttm_bo_util.c                  |  20 +
 drivers/gpu/drm/v3d/v3d_drv.h                      |   6 +-
 drivers/gpu/drm/v3d/v3d_sched.c                    |  40 +-
 drivers/gpu/drm/v3d/v3d_submit.c                   | 142 ++---
 drivers/gpu/drm/vc4/vc4_dsi.c                      |   7 +-
 drivers/gpu/drm/verisilicon/vs_bridge.c            |   8 +
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c      |  42 +-
 drivers/gpu/drm/verisilicon/vs_primary_plane.c     |  50 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |   6 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c               |  17 +-
 drivers/gpu/drm/xe/xe_bb.c                         |   4 +-
 drivers/gpu/drm/xe/xe_bb.h                         |   9 +-
 drivers/gpu/drm/xe/xe_bo.c                         |  15 +-
 drivers/gpu/drm/xe/xe_guc_ads.c                    |   5 +-
 drivers/gpu/drm/xe/xe_guc_buf.c                    |   4 +-
 drivers/gpu/drm/xe/xe_guc_submit.c                 |   2 +
 drivers/gpu/drm/xe/xe_irq.c                        |   6 +-
 drivers/gpu/drm/xe/xe_migrate.c                    |  10 +-
 drivers/gpu/drm/xe/xe_oa.c                         |  50 +-
 drivers/gpu/drm/xe/xe_page_reclaim.c               |   2 +-
 drivers/gpu/drm/xe/xe_preempt_fence.c              |  19 +-
 drivers/gpu/drm/xe/xe_preempt_fence_types.h        |   4 +-
 drivers/gpu/drm/xe/xe_ras.c                        |   2 +-
 drivers/gpu/drm/xe/xe_sa.c                         |   6 +-
 drivers/gpu/drm/xe/xe_sa.h                         |   9 +-
 drivers/gpu/drm/xe/xe_vm.c                         |  37 +-
 drivers/hwmon/Kconfig                              |   4 +-
 drivers/hwmon/aquacomputer_d5next.c                |   5 +-
 drivers/hwmon/cgbc-hwmon.c                         |   1 +
 drivers/hwmon/coretemp.c                           |   9 +-
 drivers/hwmon/da9052-hwmon.c                       |  44 +-
 drivers/hwmon/emc2305.c                            |   2 +
 drivers/hwmon/gpd-fan.c                            |   3 +-
 drivers/hwmon/it87.c                               |  55 +-
 drivers/hwmon/pmbus/max34440.c                     |   9 +-
 drivers/hwmon/pmbus/xdp710.c                       |   1 +
 drivers/hwmon/scmi-hwmon.c                         |   7 +-
 drivers/hwmon/tmp513.c                             |   9 +-
 drivers/hwmon/vexpress-hwmon.c                     |   4 +-
 drivers/hwmon/yogafan.c                            |  13 +-
 drivers/i2c/busses/i2c-cgbc.c                      |  43 +-
 drivers/i2c/busses/i2c-imx-lpi2c.c                 |   4 +-
 drivers/i2c/busses/i2c-k1.c                        |   2 +-
 drivers/i2c/busses/i2c-octeon-core.c               |   4 +-
 drivers/i2c/busses/i2c-omap.c                      |   3 -
 drivers/i2c/busses/i2c-qcom-geni.c                 |   2 +
 drivers/i2c/busses/i2c-riic.c                      |  36 +-
 drivers/i2c/busses/i2c-rtl9300.c                   |   7 +-
 drivers/i2c/busses/i2c-sh_mobile.c                 |   5 +-
 drivers/iio/accel/Kconfig                          |   2 +
 drivers/iio/adc/mcp3564.c                          |   3 +
 drivers/iio/adc/qcom-spmi-adc5-gen3.c              |   5 +-
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |   5 +-
 drivers/iio/dac/ad5758.c                           |   4 +-
 drivers/iio/dac/mcp47feb02.c                       |   3 +
 drivers/iio/light/hid-sensor-als.c                 |  16 +-
 drivers/infiniband/core/nldev.c                    |   5 +-
 drivers/infiniband/core/uverbs_cmd.c               |   4 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.c           |   9 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.h           |   1 +
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c         |  73 ++-
 drivers/infiniband/hw/irdma/ctrl.c                 |   4 +-
 drivers/infiniband/hw/irdma/defs.h                 |   1 +
 drivers/infiniband/hw/irdma/hw.c                   |   4 +-
 drivers/infiniband/hw/irdma/utils.c                |  22 +-
 drivers/infiniband/hw/irdma/verbs.c                | 170 +++---
 drivers/infiniband/hw/mlx4/mr.c                    |   3 +
 drivers/infiniband/hw/mlx5/ib_rep.c                |  23 +-
 drivers/infiniband/hw/mthca/mthca_memfree.c        |   2 +-
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c      |  13 +-
 drivers/input/joystick/stinger.c                   |   2 +-
 drivers/input/joystick/xpad.c                      |   1 +
 drivers/input/keyboard/applespi.c                  |   1 +
 drivers/input/keyboard/atkbd.c                     |  24 +
 drivers/input/keyboard/matrix_keypad.c             |  10 +-
 drivers/input/keyboard/mt6779-keypad.c             |   8 +-
 drivers/input/keyboard/pinephone-keyboard.c        |  30 +-
 drivers/input/misc/axp20x-pek.c                    |   6 +
 drivers/input/misc/xen-kbdfront.c                  |  23 +-
 drivers/input/mouse/cyapa_gen5.c                   |  33 +-
 drivers/input/rmi4/rmi_driver.c                    |   2 +-
 drivers/input/touchscreen/goodix_fwupload.c        |  13 +-
 drivers/input/touchscreen/ili210x.c                |  17 +-
 drivers/input/touchscreen/raydium_i2c_ts.c         |  18 +-
 drivers/input/touchscreen/stmfts.c                 |   5 +-
 drivers/input/touchscreen/sx8654.c                 |  13 +-
 drivers/input/touchscreen/wacom_w8001.c            |   2 +-
 drivers/iommu/vsi-iommu.c                          |  48 +-
 drivers/irqchip/qcom-pdc.c                         |   3 +
 drivers/media/common/videobuf2/videobuf2-core.c    |  89 ++-
 drivers/media/pci/intel/ipu6/ipu6-dma.c            |  44 +-
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c      |   2 +
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c     |   6 +-
 drivers/media/pci/intel/ipu6/ipu6-mmu.c            |   2 +
 drivers/media/pci/intel/ipu6/ipu6-mmu.h            |   2 +
 drivers/media/pci/intel/ivsc/mei_csi.c             |  15 +-
 drivers/media/platform/amd/isp4/isp4_subdev.c      |  15 +-
 drivers/media/platform/amd/isp4/isp4_video.c       |   2 +-
 drivers/memory/atmel-ebi.c                         |  27 +-
 drivers/memory/fsl_ifc.c                           |  75 +--
 drivers/memstick/core/memstick.c                   |   2 +-
 drivers/memstick/core/ms_block.c                   |  13 +-
 drivers/memstick/core/mspro_block.c                |   9 +-
 drivers/memstick/host/r592.c                       |   2 +-
 drivers/memstick/host/rtsx_usb_ms.c                |   2 +-
 drivers/misc/fastrpc.c                             |  81 ++-
 drivers/misc/rpmb-core.c                           |  20 +-
 drivers/mmc/core/block.c                           |   1 +
 drivers/mmc/core/card.h                            |   1 +
 drivers/mmc/core/core.c                            |  19 +-
 drivers/mmc/core/mmc_test.c                        |   1 +
 drivers/mmc/core/queue.c                           |   2 +
 drivers/mmc/core/quirks.h                          |   9 +
 drivers/mmc/core/sd.c                              |   4 +-
 drivers/mmc/core/sdio_bus.c                        |  24 +-
 drivers/mmc/host/bcm2835.c                         |  13 +-
 drivers/mmc/host/dw_mmc.c                          |   9 +-
 drivers/mmc/host/mmci.c                            |  63 +-
 drivers/mmc/host/mmci.h                            |   4 +
 drivers/mmc/host/mmci_stm32_sdmmc.c                |  28 +-
 drivers/mmc/host/rtsx_usb_sdmmc.c                  |   8 +-
 drivers/mmc/host/sdhci-pci-gli.c                   |  29 +-
 drivers/mmc/host/sh_mmcif.c                        |  91 ++-
 drivers/mmc/host/sunxi-mmc.c                       |   6 +-
 drivers/mtd/chips/cfi_cmdset_0002.c                |  13 +-
 drivers/mtd/nand/spi/core.c                        |   2 +
 drivers/net/amt.c                                  | 671 ++++++++++++++++-----
 drivers/net/bonding/bond_main.c                    |   7 +-
 drivers/net/can/dev/netlink.c                      |  22 +-
 drivers/net/can/flexcan/flexcan-core.c             |  12 +-
 drivers/net/can/spi/mcp251x.c                      |  36 +-
 drivers/net/can/usb/gs_usb.c                       |   2 +-
 drivers/net/ethernet/amazon/ena/ena_com.c          |   2 +-
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |   1 -
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          | 197 ++++--
 drivers/net/ethernet/broadcom/bnxt/bnxt.h          |   2 +
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c     |  51 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c   |   3 +
 drivers/net/ethernet/freescale/fec_main.c          |  21 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  22 +-
 drivers/net/ethernet/google/gve/gve_rx_dqo.c       |  86 ++-
 drivers/net/ethernet/intel/ice/ice_dpll.c          |  37 +-
 drivers/net/ethernet/intel/ice/ice_lag.c           |   5 +-
 drivers/net/ethernet/intel/ice/ice_ptp.c           |   6 -
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c        |  42 +-
 drivers/net/ethernet/intel/ice/ice_sriov.c         |   7 +
 drivers/net/ethernet/intel/ice/ice_txrx.c          |  12 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |   8 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   |  70 ++-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.h   |  21 +-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         | 171 +++---
 .../mellanox/mlx5/core/en_accel/ipsec_offload.c    |  27 +-
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c         |  19 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  19 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c   |  21 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |   7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_txrx.c  |  39 +-
 .../net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/health.c   |  12 +
 .../net/ethernet/mellanox/mlx5/core/lib/devcom.c   |  14 +
 .../net/ethernet/mellanox/mlx5/core/lib/devcom.h   |   2 +
 .../net/ethernet/mellanox/mlx5/core/lib/vxlan.c    |  24 +-
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |   1 +
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c     |   3 +
 .../microchip/sparx5/lan969x/lan969x_fdma.c        |  11 +-
 .../net/ethernet/microchip/sparx5/sparx5_fdma.c    |  12 +-
 .../ethernet/microchip/sparx5/sparx5_mactable.c    |   6 +-
 drivers/net/ethernet/pensando/ionic/ionic_dev.h    |   3 +-
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    |   7 +
 drivers/net/ethernet/pensando/ionic/ionic_lif.c    |  10 +-
 drivers/net/ethernet/spacemit/k1_emac.c            |  19 +-
 drivers/net/ethernet/stmicro/stmmac/common.h       |   1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac4_dma.h   |   5 +
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   2 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   1 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  51 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c   |   9 +
 drivers/net/ethernet/via/via-rhine.c               |  12 +
 drivers/net/gtp.c                                  |   2 +
 drivers/net/phy/bcm-phy-ptp.c                      |  19 +-
 drivers/net/pse-pd/tps23881.c                      |   4 +-
 drivers/net/tap.c                                  |   2 +
 drivers/net/team/team_core.c                       |   8 +
 drivers/net/tun.c                                  |  99 ++-
 drivers/net/usb/usbnet.c                           |   8 +-
 drivers/net/veth.c                                 |   9 +-
 drivers/net/virtio_net.c                           |   3 +-
 drivers/net/wireless/ath/ath10k/wmi.c              |   2 +-
 drivers/net/wireless/ath/ath9k/ath9k.h             |   3 -
 drivers/net/wireless/ath/ath9k/beacon.c            |  10 +-
 drivers/net/wireless/ath/ath9k/htc.h               |   2 -
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |  10 +-
 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |   3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |   2 +-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c        |   3 +
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c        |   4 +-
 drivers/net/wireless/nxp/nxpwifi/11h.c             |  23 +-
 drivers/net/wireless/nxp/nxpwifi/11n.c             |  16 +
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c   |  11 +
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c        |  72 ++-
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c          |  14 +
 drivers/net/wireless/nxp/nxpwifi/fw.h              |  10 +
 drivers/net/wireless/nxp/nxpwifi/main.h            |   2 +-
 drivers/net/wireless/nxp/nxpwifi/scan.c            |  44 +-
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         |  37 +-
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c        |  13 +-
 drivers/net/wireless/realtek/rtw89/coex.c          |   3 +-
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c        |   2 -
 drivers/nvdimm/namespace_devs.c                    |  11 +-
 drivers/nvme/host/core.c                           |  13 +-
 drivers/nvme/host/fc.c                             |  26 +-
 drivers/nvme/host/multipath.c                      |   3 +-
 drivers/nvme/host/nvme.h                           |   2 +-
 drivers/nvme/host/pci.c                            |  15 +-
 drivers/nvme/host/pr.c                             |   6 +-
 drivers/nvme/host/tcp.c                            |   5 +-
 drivers/nvme/host/trace.c                          |   2 +-
 drivers/nvme/target/admin-cmd.c                    |   1 +
 drivers/nvme/target/auth.c                         |  67 +-
 drivers/nvme/target/configfs.c                     |   4 +-
 drivers/nvme/target/fcloop.c                       |  28 +-
 drivers/nvmem/airoha-smc-efuses.c                  |   4 +-
 drivers/nvmem/core.c                               |   4 +-
 drivers/nvmem/imx-ocotp-scu.c                      |   7 +
 drivers/nvmem/layouts/onie-tlv.c                   |   9 +-
 drivers/nvmem/sprd-efuse.c                         |  17 +-
 drivers/parisc/eisa.c                              |   2 +-
 drivers/pci/controller/dwc/pcie-dw-rockchip.c      |  24 +-
 drivers/pci/pci-sysfs.c                            |  10 +-
 drivers/pci/quirks.c                               |   1 +
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c          |   5 +-
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c     |   5 +-
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c       |   4 +-
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c      |   8 +-
 drivers/phy/samsung/phy-exynos5-usbdrd.c           |  17 +-
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c   |   4 +-
 drivers/pinctrl/pinctrl-ingenic.c                  |  37 +-
 drivers/pinctrl/pinctrl-ocelot.c                   |   4 +-
 drivers/pinctrl/pinctrl-scmi.c                     |   5 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c           |   1 +
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  17 +-
 drivers/pinctrl/qcom/pinctrl-sc8180x.c             |   1 +
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c           |  11 +-
 drivers/pinctrl/realtek/pinctrl-rtd.c              |   2 +-
 drivers/pinctrl/tegra/pinctrl-tegra186.c           | 102 ++--
 .../raspberrypi/vchiq-interface/vchiq_arm.c        |   2 +-
 drivers/pmdomain/core.c                            |   8 +-
 drivers/pmdomain/imx/gpc.c                         |  28 +-
 drivers/pmdomain/imx/gpcv2.c                       |   2 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              |   4 +-
 drivers/pmdomain/mediatek/mt8183-pm-domains.h      |   9 +
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  59 +-
 drivers/pmdomain/renesas/rcar-sysc.c               |   7 +-
 drivers/pmdomain/rockchip/pm-domains.c             |  97 ++-
 drivers/pmdomain/samsung/exynos-pm-domains.c       |   1 +
 drivers/power/supply/max77759_charger.c            |   4 +-
 drivers/power/supply/mt6360_charger.c              |   2 +-
 drivers/power/supply/power_supply_core.c           |  12 +-
 drivers/regulator/axp20x-regulator.c               |  12 +-
 drivers/regulator/mt6363-regulator.c               |  53 +-
 drivers/regulator/tps65132-regulator.c             |   4 +-
 drivers/s390/char/sclp.h                           |  22 +-
 drivers/s390/char/sclp_ocf.c                       |   4 +-
 drivers/s390/char/sclp_tty.c                       |  21 +-
 drivers/scsi/device_handler/scsi_dh_alua.c         |   9 +-
 drivers/scsi/leapraid/leapraid_os.c                |  10 +-
 drivers/scsi/leapraid/leapraid_transport.c         |   9 +
 drivers/scsi/libfc/fc_rport.c                      |   9 +-
 drivers/scsi/mpt3sas/mpt3sas_base.c                |  16 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                 |  18 +-
 drivers/scsi/qla2xxx/qla_dbg.c                     |   2 +-
 drivers/scsi/qla2xxx/qla_fw.h                      |   5 +-
 drivers/scsi/qla2xxx/qla_os.c                      |  75 ++-
 drivers/scsi/scsi_bsg.c                            |  10 +-
 drivers/scsi/scsi_ioctl.c                          |  16 +-
 drivers/scsi/scsi_lib.c                            |   7 +-
 drivers/slimbus/messaging.c                        |  10 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |  12 +
 drivers/soc/tegra/pmc.c                            |  23 +-
 drivers/spi/spi-fsl-lpspi.c                        |   4 +-
 drivers/spi/spi-geni-qcom.c                        |  91 ++-
 drivers/spi/spi-omap2-mcspi.c                      |   7 +
 drivers/spi/spi-virtio.c                           |  29 +-
 drivers/spi/spi-zynqmp-gqspi.c                     |   3 +-
 drivers/target/iscsi/iscsi_target_nego.c           |   4 +-
 drivers/target/target_core_alua.c                  |   8 +
 drivers/target/target_core_fabric_lib.c            |   9 +-
 drivers/target/target_core_pr.c                    |  50 +-
 drivers/target/target_core_pr.h                    |   1 +
 drivers/target/target_core_pscsi.c                 |   5 +-
 drivers/target/target_core_sbc.c                   |   8 +
 drivers/target/target_core_spc.c                   |  34 +-
 drivers/target/target_core_transport.c             |   2 +-
 drivers/target/target_core_user.c                  |   7 +-
 drivers/target/target_core_xcopy.c                 |   4 +
 drivers/tee/optee/notif.c                          |   2 +-
 drivers/tee/qcomtee/user_obj.c                     |   4 +
 drivers/tee/tee_core.c                             |   8 +-
 drivers/tee/tee_shm.c                              |   8 +-
 .../intel/int340x_thermal/int3400_thermal.c        |   3 +-
 drivers/thermal/intel/intel_hfi.c                  |  27 +-
 drivers/thermal/thermal_sysfs.c                    |  16 +-
 drivers/thunderbolt/tb.h                           |   2 +
 drivers/thunderbolt/usb4_port.c                    |  12 +-
 drivers/thunderbolt/xdomain.c                      |  12 +-
 drivers/tty/serial/rp2.c                           |   4 +-
 drivers/tty/serial/sh-sci.c                        |   6 +-
 drivers/tty/tty_io.c                               |   2 +-
 drivers/ufs/core/ufs-mcq.c                         |  34 ++
 drivers/ufs/core/ufs-rpmb.c                        |   5 -
 drivers/ufs/core/ufshcd.c                          |  24 +-
 drivers/ufs/host/ufs-qcom.c                        |  12 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 +
 drivers/ufs/host/ufs-sprd.c                        |   8 +
 drivers/ufs/host/ufshcd-pci.c                      |   4 +-
 drivers/usb/class/cdc-acm.c                        |   6 +-
 drivers/usb/core/hcd.c                             |  17 +-
 drivers/usb/core/quirks.c                          |  43 +-
 drivers/usb/gadget/configfs.c                      |   3 +-
 drivers/usb/gadget/function/f_ecm.c                |   8 -
 drivers/usb/gadget/function/f_fs.c                 |  34 +-
 drivers/usb/gadget/function/f_hid.c                |  34 +-
 drivers/usb/gadget/function/f_loopback.c           |   7 +-
 drivers/usb/gadget/function/f_midi2.c              |  57 +-
 drivers/usb/gadget/function/f_ncm.c                |  38 +-
 drivers/usb/gadget/function/f_phonet.c             |   5 +-
 drivers/usb/gadget/function/f_printer.c            |  14 +-
 drivers/usb/gadget/function/f_tcm.c                |   9 +
 drivers/usb/gadget/function/f_uac2.c               |   6 +-
 drivers/usb/gadget/function/u_audio.c              |  17 +-
 drivers/usb/gadget/function/uvc_configfs.c         |  19 +-
 drivers/usb/gadget/function/uvc_v4l2.c             |   5 +
 drivers/usb/gadget/function/uvc_video.c            |   4 +
 drivers/usb/gadget/udc/aspeed-vhub/core.c          |   4 +-
 drivers/usb/gadget/udc/aspeed_udc.c                |   4 +-
 drivers/usb/gadget/udc/atmel_usba_udc.c            |   5 +-
 drivers/usb/gadget/udc/core.c                      |  10 +-
 drivers/usb/gadget/udc/m66592-udc.c                |  10 +-
 drivers/usb/gadget/udc/pch_udc.c                   |   8 +-
 drivers/usb/gadget/udc/r8a66597-udc.c              |  24 +-
 drivers/usb/gadget/udc/r8a66597-udc.h              |   1 +
 drivers/usb/gadget/udc/renesas_usbf.c              |   8 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   4 +-
 drivers/usb/gadget/udc/tegra-xudc.c                |  14 +-
 drivers/usb/host/pci-quirks.c                      |  22 +-
 drivers/usb/host/xhci-ring.c                       |   7 +-
 drivers/usb/host/xhci-sideband.c                   | 151 +++--
 drivers/usb/host/xhci-tegra.c                      |   2 +-
 drivers/usb/host/xhci.c                            |  87 +--
 drivers/usb/host/xhci.h                            |   2 -
 drivers/usb/misc/onboard_usb_dev.c                 |   1 +
 drivers/usb/misc/onboard_usb_dev.h                 |   1 +
 drivers/usb/mtu3/mtu3_core.c                       |   5 +-
 drivers/usb/mtu3/mtu3_dr.c                         |   2 +-
 drivers/usb/musb/musb_core.c                       |  31 +-
 drivers/usb/musb/musb_dsps.c                       |  11 +
 drivers/usb/phy/phy-gpio-vbus-usb.c                |   8 +
 drivers/usb/serial/f81232.c                        |   3 +
 drivers/usb/serial/mct_u232.c                      |   2 +-
 drivers/usb/storage/unusual_devs.h                 |  19 +
 drivers/usb/typec/ucsi/ucsi.c                      |   3 +-
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |   7 +
 drivers/watchdog/aspeed_wdt.c                      |   9 +-
 drivers/watchdog/da9063_wdt.c                      |  13 +-
 drivers/watchdog/dw_wdt.c                          |   1 +
 drivers/watchdog/imx2_wdt.c                        |  13 +-
 drivers/watchdog/sbsa_gwdt.c                       |   9 +-
 fs/btrfs/direct-io.c                               |  13 +-
 fs/btrfs/disk-io.c                                 |  18 +-
 fs/btrfs/file.c                                    |   9 +-
 fs/btrfs/reflink.c                                 |   8 +-
 fs/btrfs/transaction.c                             |  15 +-
 fs/btrfs/tree-log.c                                |  11 +-
 fs/btrfs/zoned.c                                   |  10 +-
 fs/efivarfs/vars.c                                 |   2 +-
 fs/erofs/dir.c                                     |   5 +-
 fs/erofs/super.c                                   |  41 +-
 fs/erofs/zdata.c                                   |   8 +-
 fs/ext4/dir.c                                      |   2 +-
 fs/ext4/ext4.h                                     |  22 +-
 fs/ext4/ext4_extents.h                             |   3 +-
 fs/ext4/extents-test.c                             |   8 +-
 fs/ext4/extents.c                                  | 182 ++++--
 fs/ext4/extents_status.c                           |  32 +-
 fs/ext4/fast_commit.c                              |  73 ++-
 fs/ext4/file.c                                     |  17 +-
 fs/ext4/ialloc.c                                   |   7 +-
 fs/ext4/indirect.c                                 |   2 +-
 fs/ext4/inline.c                                   |  22 +-
 fs/ext4/inode.c                                    | 103 +++-
 fs/ext4/ioctl.c                                    |  10 +-
 fs/ext4/mballoc.c                                  |   2 +
 fs/ext4/migrate.c                                  |  40 +-
 fs/ext4/orphan.c                                   |   8 +-
 fs/ext4/page-io.c                                  |  12 +
 fs/ext4/super.c                                    |  14 +-
 fs/ext4/xattr.c                                    |  26 +
 fs/fuse/backing.c                                  |   6 +-
 fs/fuse/dax.c                                      |  49 +-
 fs/fuse/file.c                                     |  41 +-
 fs/fuse/fuse_i.h                                   |   4 +-
 fs/fuse/iomode.c                                   |  75 +--
 fs/fuse/passthrough.c                              |  19 +-
 fs/fuse/readdir.c                                  |  64 +-
 fs/fuse/virtio_fs.c                                |  71 ++-
 fs/iomap/buffered-io.c                             |  34 +-
 fs/jbd2/checkpoint.c                               |  10 +-
 fs/jbd2/commit.c                                   |  13 +-
 fs/jbd2/journal.c                                  |  25 +-
 fs/smb/client/cifs_unicode.c                       |   6 +-
 fs/smb/client/cifsacl.c                            |   5 +-
 fs/smb/client/cifsglob.h                           |   3 +
 fs/smb/client/cifssmb.c                            |   6 +-
 fs/smb/client/connect.c                            |  18 +-
 fs/smb/client/dfs.c                                |  32 +-
 fs/smb/client/dfs_cache.c                          |  31 +
 fs/smb/client/dfs_cache.h                          |   1 +
 fs/smb/client/dir.c                                |  37 +-
 fs/smb/client/file.c                               |  12 +-
 fs/smb/client/misc.c                               |  13 +-
 fs/smb/client/sess.c                               |   2 +-
 fs/smb/client/smb1debug.c                          |   5 +-
 fs/smb/client/smb1misc.c                           |   5 +-
 fs/smb/client/smb2ops.c                            | 114 +++-
 fs/smb/client/smb2pdu.c                            |  19 +-
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/smbdirect.c                          | 186 ++++--
 fs/smb/client/smbdirect.h                          |  11 +-
 fs/smb/client/transport.c                          |   2 +-
 fs/smb/common/compress/lz77.c                      |   6 +-
 fs/smb/server/misc.c                               |   3 +-
 fs/smb/server/smb2pdu.c                            |  79 ++-
 fs/smb/server/vfs.c                                |   5 +-
 fs/smb/smbdirect/accept.c                          |  90 ++-
 fs/smb/smbdirect/connect.c                         |  74 ++-
 fs/smb/smbdirect/connection.c                      | 217 ++++++-
 fs/smb/smbdirect/internal.h                        |  12 +
 fs/smb/smbdirect/listen.c                          |  66 +-
 fs/smb/smbdirect/mr.c                              | 296 ++++++++-
 fs/smb/smbdirect/socket.c                          | 398 ++++++++----
 fs/smb/smbdirect/socket.h                          |  62 +-
 fs/zonefs/super.c                                  |   6 +-
 include/drm/ttm/ttm_bo.h                           |  15 +-
 include/linux/bpf.h                                |   1 +
 include/linux/can/core.h                           |   2 +-
 include/linux/cgroup.h                             |   5 +
 include/linux/dma-fence.h                          |  21 +-
 include/linux/fprobe.h                             |   4 +
 include/linux/gpio/driver.h                        |   2 +-
 include/linux/lsm_audit.h                          |   2 +-
 include/linux/mlx5/mlx5_ifc.h                      |   4 +-
 include/linux/mm_inline.h                          |   6 +-
 include/linux/mm_types.h                           |   3 +-
 include/linux/netdevice.h                          |  20 +
 include/linux/perf_event.h                         |   2 +
 include/linux/power_supply.h                       |   2 +-
 include/linux/rpmb.h                               |   3 +
 include/linux/rwlock.h                             |   8 +-
 include/linux/sched/isolation.h                    |   6 +-
 include/linux/skmsg.h                              |  19 +
 include/linux/smbdirect.h                          |   8 +-
 include/linux/swap.h                               |   2 +-
 include/linux/usb/xhci-sideband.h                  |   4 +-
 include/linux/vmalloc.h                            |   1 +
 include/media/videobuf2-core.h                     |   8 +-
 include/net/amt.h                                  |  32 +-
 include/net/bluetooth/hci_core.h                   |   1 +
 include/net/ip.h                                   |  12 +-
 include/net/tcp.h                                  |  20 +-
 include/sound/cs35l56.h                            |   2 +-
 include/trace/stages/init.h                        |   4 +-
 include/uapi/linux/landlock.h                      |  17 +-
 io_uring/bpf-ops.c                                 |   9 +-
 io_uring/bpf-ops.h                                 |   4 +
 io_uring/kbuf.h                                    |  12 +
 io_uring/net.c                                     |   2 +-
 io_uring/rsrc.c                                    |  10 +-
 io_uring/sqpoll.c                                  |   6 +
 ipc/msg.c                                          |  14 +-
 kernel/bpf/bpf_lsm.c                               |   2 +
 kernel/bpf/core.c                                  |  20 +-
 kernel/bpf/trampoline.c                            |   2 +-
 kernel/cgroup/cgroup.c                             |  56 +-
 kernel/cgroup/cpuset.c                             |  12 +-
 kernel/cgroup/freezer.c                            |  76 ++-
 kernel/dma/pool.c                                  |  48 +-
 kernel/events/core.c                               | 193 +++---
 kernel/events/uprobes.c                            |  52 +-
 kernel/fork.c                                      |   2 +-
 kernel/kprobes.c                                   | 505 ++++++++++++----
 kernel/sched/core.c                                |  75 ++-
 kernel/sched/ext/ext.c                             | 462 +++++++++-----
 kernel/sched/ext/internal.h                        |   4 +
 kernel/sched/ext/sub.c                             |   6 +
 kernel/sched/ext/types.h                           |   1 +
 kernel/sched/fair.c                                | 117 ++--
 kernel/sched/idle.c                                |   7 +
 kernel/sched/isolation.c                           |  23 +-
 kernel/sched/pelt.c                                |   4 +-
 kernel/sched/sched.h                               |  22 +
 kernel/time/jiffies.c                              |  21 +-
 kernel/trace/fprobe.c                              | 116 ++--
 kernel/trace/ftrace.c                              |  10 +-
 kernel/trace/ring_buffer.c                         |  96 ++-
 kernel/trace/trace.c                               |  36 +-
 kernel/trace/trace.h                               |   3 +-
 kernel/trace/trace_eprobe.c                        |   5 +-
 kernel/trace/trace_events_filter.c                 |  55 +-
 kernel/trace/trace_fprobe.c                        |  24 +-
 kernel/trace/trace_hwlat.c                         |  41 +-
 kernel/trace/trace_kprobe.c                        |  21 +-
 kernel/trace/trace_probe.c                         |  11 +-
 kernel/trace/trace_probe.h                         |  12 +
 kernel/trace/trace_snapshot.c                      |  13 +-
 kernel/trace/tracing_map.c                         |   8 +-
 kernel/tracepoint.c                                |  77 ++-
 kernel/workqueue.c                                 |  58 +-
 lib/crypto/Makefile                                |  58 +-
 lib/test_maple_tree.c                              | 197 ++++++
 lib/xarray.c                                       |   3 +-
 mm/damon/core.c                                    |  16 +-
 mm/damon/stat.c                                    |  19 +-
 mm/execmem.c                                       | 109 ++--
 mm/hmm.c                                           |   3 +-
 mm/memcontrol.c                                    |  15 +-
 mm/mmap_lock.c                                     |   2 +
 mm/rmap.c                                          |  70 +--
 mm/slab_common.c                                   |  10 +-
 mm/swapfile.c                                      |  25 +-
 mm/vmalloc.c                                       |  94 ++-
 net/6lowpan/6lowpan_i.h                            |  13 +-
 net/6lowpan/core.c                                 |   2 +-
 net/batman-adv/send.c                              |   1 +
 net/bluetooth/6lowpan.c                            |  18 +-
 net/bluetooth/hci_conn.c                           |  11 +-
 net/bluetooth/hci_core.c                           |  24 +-
 net/bluetooth/hci_event.c                          |  42 +-
 net/bluetooth/hci_sync.c                           | 131 +++-
 net/bluetooth/l2cap_core.c                         |  63 +-
 net/bluetooth/l2cap_sock.c                         |   4 +-
 net/bluetooth/mgmt.c                               |  19 +-
 net/bluetooth/smp.c                                |  13 +-
 net/bridge/br_mdb.c                                |  29 +-
 net/bridge/br_private.h                            |   1 +
 net/can/af_can.c                                   |   6 +-
 net/can/af_can.h                                   |   2 +-
 net/can/bcm.c                                      | 128 ++--
 net/can/gw.c                                       |   2 +-
 net/can/isotp.c                                    |  85 ++-
 net/can/j1939/bus.c                                |  34 +-
 net/can/j1939/j1939-priv.h                         |   1 +
 net/can/j1939/main.c                               |   2 +-
 net/can/j1939/transport.c                          |  14 +-
 net/can/proc.c                                     |  26 +-
 net/can/raw.c                                      |  45 +-
 net/core/dev.c                                     |   5 +-
 net/core/dev.h                                     |   6 -
 net/core/filter.c                                  |  39 +-
 net/core/net-sysfs.c                               | 134 ++--
 net/core/netdev_work.c                             |   4 +-
 net/core/rtnetlink.c                               |  41 +-
 net/core/skbuff.c                                  |   4 +
 net/core/skmsg.c                                   |  13 +-
 net/core/sock_map.c                                |   9 +
 net/core/stream.c                                  |   6 +-
 net/dcb/dcbnl.c                                    |   7 +
 net/devlink/netlink.c                              |   5 +-
 net/ieee802154/nl802154.c                          |   2 +-
 net/ipv4/fib_trie.c                                |   3 +-
 net/ipv4/fou_core.c                                |   9 +
 net/ipv4/icmp.c                                    |  12 +
 net/ipv4/inet_hashtables.c                         |  10 +-
 net/ipv4/ip_gre.c                                  |   1 +
 net/ipv4/ip_output.c                               |   8 +
 net/ipv4/tcp_bpf.c                                 |  93 ++-
 net/ipv4/tcp_cong.c                                |   6 +
 net/ipv4/tcp_fastopen.c                            |   2 +-
 net/ipv4/tcp_input.c                               |  21 +-
 net/ipv4/tcp_ipv4.c                                |  44 +-
 net/ipv4/tcp_output.c                              |   2 +-
 net/ipv4/udp.c                                     |  45 +-
 net/ipv6/addrconf.c                                |   6 +-
 net/ipv6/exthdrs.c                                 |  49 +-
 net/ipv6/icmp.c                                    |  23 +
 net/ipv6/ioam6_iptunnel.c                          |  16 +-
 net/ipv6/ip6_fib.c                                 |   7 +
 net/ipv6/ip6_gre.c                                 |   6 +-
 net/ipv6/ip6_output.c                              |  14 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |  28 +-
 net/ipv6/raw.c                                     |   5 +
 net/ipv6/seg6_local.c                              |   7 +
 net/ipv6/tcp_ipv6.c                                |  37 +-
 net/ipv6/udp.c                                     |   6 +
 net/l2tp/l2tp_ip6.c                                |   5 +
 net/mac80211/cfg.c                                 |  20 +-
 net/mac80211/driver-ops.c                          |   1 +
 net/mac80211/driver-ops.h                          |   2 +-
 net/mac80211/iface.c                               |  42 +-
 net/mac80211/parse.c                               |   9 +-
 net/mac80211/pm.c                                  |   6 +-
 net/mac80211/tx.c                                  |   7 +
 net/mac80211/util.c                                |  28 +-
 net/mac802154/iface.c                              |   5 +-
 net/mac802154/rx.c                                 |   4 +-
 net/mac802154/scan.c                               |  41 +-
 net/mptcp/pm_kernel.c                              |   8 +-
 net/mptcp/protocol.c                               | 151 +++--
 net/mptcp/protocol.h                               |   2 +-
 net/netfilter/ipvs/ip_vs_core.c                    |   3 +-
 net/netfilter/ipvs/ip_vs_proto_sctp.c              |   7 +
 net/netfilter/ipvs/ip_vs_proto_tcp.c               |   7 +
 net/netfilter/ipvs/ip_vs_proto_udp.c               |   6 +
 net/netfilter/ipvs/ip_vs_sync.c                    |   9 +-
 net/netfilter/nfnetlink_queue.c                    |   8 +
 net/packet/af_packet.c                             |  19 +-
 net/psp/psp_main.c                                 |  21 +-
 net/rds/af_rds.c                                   |   4 +-
 net/rds/tcp.h                                      |   1 +
 net/rds/tcp_recv.c                                 |  66 +-
 net/sched/act_gate.c                               |  34 +-
 net/sctp/outqueue.c                                |   7 +-
 net/sctp/primitive.c                               |   3 +-
 net/sctp/sm_make_chunk.c                           |   8 +-
 net/sctp/sm_statefuns.c                            |   3 +-
 net/tipc/bcast.c                                   |   3 +-
 net/tipc/monitor.c                                 |  19 +-
 net/tipc/socket.c                                  |   5 +
 net/tls/tls_sw.c                                   |  13 +-
 net/unix/af_unix.c                                 |  59 +-
 net/vmw_vsock/af_vsock.c                           |  24 +-
 net/vmw_vsock/vsock_bpf.c                          |   1 -
 net/wireless/nl80211.c                             |   3 +
 net/wireless/scan.c                                |  14 +-
 net/wireless/util.c                                |   4 +-
 net/x25/af_x25.c                                   |   2 +-
 net/xdp/xsk.c                                      |  79 ++-
 net/xdp/xsk_buff_pool.c                            |   4 +-
 rust/bindgen_parameters                            |   6 +
 security/keys/encrypted-keys/encrypted.c           |   1 +
 security/keys/gc.c                                 |  13 +
 security/keys/internal.h                           |   2 +
 security/keys/key.c                                | 160 +++--
 security/keys/keyctl.c                             |   5 +-
 security/keys/process_keys.c                       |  52 +-
 security/keys/trusted-keys/trusted_core.c          |   1 +
 security/landlock/access.h                         |  11 +-
 security/lsm_audit.c                               |  72 +--
 security/safesetid/lsm.c                           |   8 +-
 security/selinux/avc.c                             |  20 +
 security/selinux/hooks.c                           | 173 ++++--
 security/selinux/include/conditional.h             |   2 +
 security/selinux/selinuxfs.c                       |  23 +
 security/selinux/ss/services.c                     |  29 +-
 sound/core/compress_offload.c                      |   4 +-
 sound/core/memalloc.c                              |   8 +-
 sound/core/oss/pcm_oss.c                           |   4 +
 sound/core/pcm_lib.c                               |   2 +
 sound/core/pcm_memory.c                            |   5 +
 sound/core/pcm_native.c                            |  18 +-
 sound/core/seq/seq_clientmgr.c                     |   4 +-
 sound/core/seq/seq_queue.c                         |   8 +-
 sound/core/seq/seq_queue.h                         |   4 +-
 sound/hda/codecs/realtek/alc269.c                  |  15 +-
 sound/pci/ctxfi/cttimer.c                          |   8 +-
 sound/soc/codecs/cs35l56-shared.c                  |  38 +-
 sound/soc/codecs/cs35l56.c                         | 147 ++++-
 sound/soc/codecs/cs35l56.h                         |   1 +
 sound/soc/codecs/tas2781-fmwlib.c                  |   6 +-
 sound/soc/codecs/wcd934x.c                         |   6 +
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c        |  30 +-
 sound/soc/meson/aiu-fifo-i2s.c                     |  15 +-
 sound/soc/meson/aiu-fifo-spdif.c                   |  14 +-
 sound/soc/meson/aiu-fifo.c                         |   3 +-
 sound/soc/meson/gx-formatter.c                     |  22 +-
 sound/soc/meson/gx-formatter.h                     |   4 +
 sound/soc/meson/gx-interface.h                     |   3 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |   8 +-
 sound/usb/misc/ua101.c                             |  30 +-
 sound/usb/mixer.c                                  |  52 +-
 sound/usb/mixer.h                                  |   4 +-
 sound/usb/mixer_quirks.c                           |   2 +-
 sound/usb/mixer_scarlett.c                         |  16 +-
 sound/usb/quirks.c                                 |   4 +
 sound/usb/usx2y/us144mkii_midi.c                   |   2 +-
 sound/usb/usx2y/usbusx2y.h                         |   1 +
 sound/usb/usx2y/usbusx2yaudio.c                    |  11 +-
 tools/bootconfig/Makefile                          |   1 +
 tools/bootconfig/main.c                            |   7 +-
 tools/bootconfig/test-bootconfig.sh                |  32 +-
 tools/gpio/gpio-watch.c                            |   2 +-
 tools/perf/arch/x86/util/intel-bts.c               |   1 +
 tools/perf/arch/x86/util/intel-pt.c                |   1 +
 tools/perf/builtin-record.c                        |   2 +-
 .../arch/arm64/ampere/ampereonex/memory.json       |   5 +-
 tools/perf/pmu-events/jevents.py                   |   2 +-
 tools/perf/tests/shell/annotate.sh                 |   1 -
 .../tests/shell/base_probe/test_adding_kernel.sh   |   1 -
 tools/perf/tests/shell/diff.sh                     |   1 -
 tools/perf/tests/shell/inject_aslr.sh              |   1 -
 tools/perf/tests/shell/jitdump-python.sh           |   1 -
 tools/perf/tests/shell/lib/probe_vfs_getname.sh    |  40 +-
 tools/perf/tests/shell/list.sh                     |   1 -
 tools/perf/tests/shell/pipe_test.sh                |   1 -
 tools/perf/tests/shell/probe_vfs_getname.sh        |   5 +-
 tools/perf/tests/shell/python-use.sh               |   1 -
 .../tests/shell/record+probe_libc_inet_pton.sh     |   2 -
 .../tests/shell/record+script_probe_vfs_getname.sh |  18 +-
 tools/perf/tests/shell/record.sh                   |   2 -
 tools/perf/tests/shell/record_weak_term.sh         |   1 -
 tools/perf/tests/shell/script_dlfilter.sh          |   1 -
 tools/perf/tests/shell/stat+csv_output.sh          |   1 -
 tools/perf/tests/shell/stat+json_output.sh         |   1 -
 tools/perf/tests/shell/stat+std_output.sh          |   1 -
 tools/perf/tests/shell/stat_metrics_values.sh      |   1 -
 tools/perf/tests/shell/test_arm_callgraph_fp.sh    |   1 -
 tools/perf/tests/shell/test_brstack.sh             |   1 -
 tools/perf/tests/shell/test_data_symbol.sh         |   1 -
 tools/perf/tests/shell/test_intel_pt.sh            |   1 -
 .../tests/shell/test_perf_data_converter_json.sh   |   1 -
 tools/perf/tests/shell/test_test_junit_output.sh   |   1 -
 .../tests/shell/test_uprobe_from_different_cu.sh   |   1 -
 tools/perf/tests/shell/trace+probe_vfs_getname.sh  |   6 +-
 tools/perf/tests/shell/trace_btf_enum.sh           |   1 -
 tools/perf/tests/shell/trace_btf_general.sh        |   1 -
 tools/perf/tests/shell/trace_exit_race.sh          |   1 -
 tools/perf/tests/shell/trace_record_replay.sh      |   2 -
 tools/perf/tests/shell/trace_summary.sh            |   1 -
 tools/perf/util/hist.c                             |   2 +-
 tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c     |  14 +-
 tools/perf/util/mmap.c                             |   4 +-
 tools/testing/cxl/test/cxl.c                       |  24 +-
 tools/testing/selftests/cgroup/config              |   4 +
 tools/testing/selftests/cgroup/test_cpu.c          |  80 +++
 .../filesystems/fuse/write_extend_eof_test.c       | 143 ++++-
 tools/testing/selftests/landlock/fs_test.c         |   7 +-
 tools/testing/selftests/lib.mk                     |   6 +-
 tools/testing/selftests/powerpc/Makefile           |   3 +-
 tools/testing/selftests/powerpc/pmu/Makefile       |   3 +-
 996 files changed, 14631 insertions(+), 5962 deletions(-)


