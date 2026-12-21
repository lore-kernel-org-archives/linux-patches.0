Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868529;
	b=ZKferMeyGcmZK1UzP5nhdMNxZ/iWbgtzrJ5sQcGBXNNH3YeW0BKEVCPqmq8eLPCrEvvM
	 59UiiN6+z3uZF4nUpb0kqnRR7tKIdGDAYwq5B2usGnHHjFS9/UXvWUXMnMkXQ6ysiCi7b
	 Sv4ZNgbZx/MLlpAVwdQ2PdjX4ciLwtf5SKKzU4bAkxB/yAcvKBUo/KzP74K80/fk4Y6/+
	 /lOnB5LF77jNgfQEnnNSIMuQmMW6pnZ9/OTWkZmBEhA7I/99e+ksjGgFNb3pceLNnHVD9
	 KtaoDsgMl/S3NauCa+BMxEzpLPFgxWizy+H1W8qp7LyJvu/07PEwkxQSPy9bPrvU4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=W09xLaZ3fEPLv4z3/85/eMeZvIzmvvv2wcAlIoSNnbU=;
	b=KX9/R5GnPk6rmPD+pCpCSdjC6rs55F3twieLVGRtE7DR/mnUDrEWWTF7Mh8vHksnISyF
	 rorykeTpDAe7m6Ak44yPvPVwQQjKNKsit61iPpNpTffur06/m8mvxKZZM2j0LqAxTpIjn
	 QJwyrA1TmWU2bYjcjJecrt2+7vM3MgstniKZDaxv0O/wS2w9POQ6wOUryAN0Zk6WChl6U
	 yO+EEMo4NYxAAyj+LH6dpzaP4bjxZ1HS7yZHijIRuJ3XyVKPTiAuazeTwWxLQ29h8UJI7
	 ROu1+slTiVahdvV9WTJtLG1k6Hpe2YWfNLlkP/SFTKsJp2hJATd+7QQe/+CqeNn98eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FCWfmYXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C34606A31A;
	Mon, 21 Dec 2026 15:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FCWfmYXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58A81F000D9;
	Mon, 21 Dec 2026 15:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868528;
	bh=W09xLaZ3fEPLv4z3/85/eMeZvIzmvvv2wcAlIoSNnbU=;
	h=From:To:Cc:Subject:Date;
	b=FCWfmYXIh0yQcMYLouKAUEeYsx+57cK7SmqAasjNQKySmMRKAuj6cpTXKKtaXYugj
	 NGG4N51cv5A/XuknFgaPq0iyo/HPLF/41RlaTvYNN+TYxu4k791Xs9AgnmGX6m6r0w
	 jb/029WRza3PH3PPnUtQwKR6MU31jwFs1Az5AKLs=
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
Subject: [PATCH 7.3 000/359] 7.3.11-rc1 review
Date: Mon, 21 Dec 2026 16:48:20 +0100
Message-ID: <20261221155105.993400613@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-7.3.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 7.3.11-rc1
X-KernelTest-Deadline: 2026-12-23T15:51+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 7.3.11 release.
There are 359 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 7.3.11-rc1

Florian Westphal <fw@strlen.de>
    netfilter: disable br_netfilter in user namespaces

Andrea Righi <arighi@nvidia.com>
    sched/core: Avoid requeueing a singleton balance callback

Rosen Penev <rosenp@gmail.com>
    watchdog: orion: arm the pretimeout timer only when a pretimeout is set

Petr Pavlu <petr.pavlu@suse.com>
    watchdog: Replace __MODULE_STRING() with __stringify()

Mehmet Fide <mehmet.fide@screeningeagle.com>
    i2c: imx: unmap the DMA buffer when a transfer is terminated

Mehmet Fide <mehmet.fide@screeningeagle.com>
    i2c: imx: wait for a DMA transfer in one helper

Sven Schnelle <svens@linux.ibm.com>
    s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey

Heiko Carstens <hca@linux.ibm.com>
    s390/probes: Add missing fixup for bctgr and bic

Fengnan Chang <changfengnan@bytedance.com>
    iomap: only poll direct I/O that is a single bio

Amir Goldstein <amir73il@gmail.com>
    ovl: compare lower idmaps by their mappings

Yang Siyuan <hsyysy@163.com>
    reset: core: honour optional resets when the GPIO fallback returns -ENOENT

Marek Szyprowski <m.szyprowski@samsung.com>
    ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch code

Marek Szyprowski <m.szyprowski@samsung.com>
    ARM: 9530/1: amba: Fix race condition during DMA configure at IOMMU probe time

Linus Torvalds <torvalds@linux-foundation.org>
    nospec: hide the resulting array index mask from the compiler too

Daniel von Mitschke <hello@danielvonmitschke.com>
    firewire: sbp2: use coherent DMA for the management ORB login response

Seth Langer <langerseth15@gmail.com>
    kconfig: merge_config.sh: preserve mismatch warnings with -r

Gabriele Monaco <gmonaco@redhat.com>
    kbuild: fix bash-completion for make on newer versions

Thomas Weißschuh <linux@weissschuh.net>
    kbuild: inhibit all Python bytecode writing

Ryan Neph <ryanneph@google.com>
    drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

Ryan Neph <ryanneph@google.com>
    drm/xe/guc: Fix chunk boundary overrun in crash dump check

Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
    drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Karthik Poosa <karthik.poosa@intel.com>
    drm/xe/xe_late_bind_fw: Correct fan count parsing

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: fix memory leak in tipc_node_xmit()

Chris Mason <mason@kernel.org>
    tcp: fall back to a copy at the folio refcount limit

Eric Dumazet <edumazet@kernel.org>
    tcp: fix divide by zero in tcp_rcvbuf_grow()

Tianyi Gao <tianyi@cloudflare.com>
    veth: wait for in-flight XDP before unregistering rxq with GRO on

Oarora Etimis <oaroraetimis@gmail.com>
    drm/vkms: widen the packed pixel offset to size_t

Tung Nguyen <tung.quang.nguyen@est.tech>
    tipc: fix incorrect initialization of replicast node counter

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Return XDP_TX fragments when freeing a TX ring

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Restart queues without unused AGG rings

Björn Töpel <bjorn@kernel.org>
    bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Dickson Wu <dickson.wu@certik.com>
    net/sched: protect indev name lookup with RCU

Rosen Penev <rosenp@gmail.com>
    net: bgmac: fix RX frame length check

Rosen Penev <rosenp@gmail.com>
    net: bgmac: rate limit RX error messages

Junyoung Jang <graypanda.inzag@gmail.com>
    tun: clamp zero-copy copylen to remaining payload length

Junyoung Jang <graypanda.inzag@gmail.com>
    tap: clamp zero-copy copylen to remaining payload length

Junyoung Jang <graypanda.inzag@gmail.com>
    net: tun_vnet: validate hdr_len after skipping header padding

ShanShanZhang <shanshanzhang711@gmail.com>
    gpio: uniphier: Use raw spinlock for register updates

Kyuwon Cho <kyuwon.cho@skku.edu>
    net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Ratheesh Kannoth <rkannoth@marvell.com>
    octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic

Jesper Dangaard Brouer <hawk@kernel.org>
    veth: order rx_notify_masked store in the veth_poll() re-arm path

Marek Kroemeke <mkroemeke@cloudflare.com>
    veth: order rx_notify_masked store before __napi_schedule()

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    net/sched: taprio: fix race between taprio_change() and advance_sched()

James Burton <jamesburton@meta.com>
    tun: disallow CAIF and InfiniBand link types in TUNSETLINK

Marek Szyprowski <m.szyprowski@samsung.com>
    drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks

Shirong Zhao <shxzhaosr@163.com>
    drm/exynos: reject zero-sized plane destination

Chen-Yu Tsai <wenst@chromium.org>
    drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Chris Mason <mason@kernel.org>
    tls: fix length underflow in tls_enc_record()

mahuixin <enjoyyourlife615@gmail.com>
    tools/bootconfig: Return parse errors for standalone configs

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tools/bootconfig: Add tests for unclosed brace position and mixed-kv limits

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Reject unexpected data after null character

Chris Mason <mason@kernel.org>
    iomap: don't report -EINTR from direct I/O to fserror

Andrew Morton <akpm@linux-foundation.org>
    kernfs: fix a race on the count of mmapped files

Kyuwon Cho <kyuwon.cho@skku.edu>
    tracing: Fix double free of event probe data on registration failure

Josef Bacik <josef@bacik.io>
    pidfs: don't report ppid 0 for a task being reaped

Gleb Chesnokov <gleb.chesnokov@scst.dev>
    block: drop the claim on a rejected write open by path

Chris Mason <mason@kernel.org>
    tsacct: don't read the leader of a reaped thread

Chris Mason <mason@kernel.org>
    fork: make init_task the parent of idle tasks

Kyuwon Cho <kyuwon.cho@skku.edu>
    autofs: use a generation counter for expiry waiters

Zhenwen Liang <zhenwenliang@google.com>
    fs: order the i_readcount increment before the break_lease() check

Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
    fs/ntfs3: fix double ni_unlock() in ntfs_readdir()

Josef Bacik <josef@bacik.io>
    kernfs: don't take a failed id allocation for a wrap

Josef Bacik <josef@bacik.io>
    kernfs: RCU free a new node that was already in the idr

Josef Bacik <josef@bacik.io>
    kernfs: deactivate a new node before publishing its id

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction

ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
    gpio: bound the gpiochip ID allocation

Dimitri Daskalakis <daskald@meta.com>
    net/mlx5e: Hold netdev instance lock for XDP features on profile change

Guanxin Li <202635561@mail.sdu.edu.cn>
    perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Qing Wang <wangqing7171@gmail.com>
    perf/core: Fix missing namespace and cgroup sideband records

Thaumy Cheng <thaumy.love@gmail.com>
    perf/core: Preserve the hardware index field for missing branch stacks

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Fix MTU probe with zerocopy or devmem skb.

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't allow changing l3mdev between bind() and listen().

Björn Töpel <bjorn@kernel.org>
    intel: Copy the exact length of XSk packets to skbs

Björn Töpel <bjorn@kernel.org>
    xdp: Size zero-copy skbs from the data, not the frame size

Björn Töpel <bjorn@kernel.org>
    libeth: xsk: Count each XDP_TX buffer on its own

Ja Mozart <zhangtao.ma@rock-chips.com>
    PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()

Björn Töpel <bjorn@kernel.org>
    xsk: Annotate the lockless accesses of cached_need_wakeup

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/i915/perf: Enable the stream before installing its fd

Arun R Murthy <arun.r.murthy@intel.com>
    drm/i915/scaler: Prune YUV420 modes against the max source width

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: restore line configuration in the noirq phase

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: report the PWM polarity in .get_state()

Julius Bairaktaris <julius@bairaktaris.de>
    net: gso: count the SCTP header of encapsulated SCTP GSO packets

Julius Bairaktaris <julius@bairaktaris.de>
    net: gso: count the inner UDP header of encapsulated UDP GSO packets

Julius Bairaktaris <julius@bairaktaris.de>
    net: gro: set the inner transport header of encapsulated fraglist packets

Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
    accel/qaic: hold dma_resv lock when mapping imported buffers

Valery Teslenko <teslenko.70@mail.ru>
    ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9

Jernej Skrabec <jernej.skrabec@gmail.com>
    drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Kyuwon Cho <kyuwon.cho@skku.edu>
    macvlan: reset conntrack on broadcast delivery

Pablo Mazzini <pmazzini@gmail.com>
    arm64: dts: allwinner: a523: drop the PA GPIO interrupt

Zijie Zhao <zzjas98@gmail.com>
    crypto: nx - Fix double of_node_put() in find_nx_device_tree()

Shengjiu Wang <shengjiu.wang@nxp.com>
    ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Maciej Strozek <mstrozek@opensource.cirrus.com>
    ASoC: ops: Fix volume limit for SX controls

Andrey Derkach <gabin278@gmail.com>
    pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Yuho Choi <oss.patchbox@gmail.com>
    vfio/ccw: Flush notoper_work before returning from reset

Zhendong Liu <yzddmr6@gmail.com>
    pinctrl: qcom: sm8750: add the I2C strong pull-up bit

Shradha Gupta <shradhagupta@microsoft.com>
    tools: hv: Zero unused bytes in KVP pool records

Emil Tantilov <emil.s.tantilov@intel.com>
    idpf: release PTP before freeing vports on the init task error path

Emil Tantilov <emil.s.tantilov@intel.com>
    idpf: fix use-after-free in the PTP auxiliary worker

Ayush Yaduvanshi <ayush37735@gmail.com>
    idpf: fix kernel-doc parameter descriptions

Yuho Choi <oss.patchbox@gmail.com>
    idpf: Fix vport IRQ name leak on request failure

Yuho Choi <oss.patchbox@gmail.com>
    nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

xiongweimin <xiongweimin@kylinos.cn>
    vhost-vdpa: reject zero-size unmap

Nikolai Dokutovich <ndokutovich@gmail.com>
    vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Michael S. Tsirkin <mst@redhat.com>
    virtio_balloon: submit reported pages as individual buffers

Michael S. Tsirkin <mst@redhat.com>
    virtio_ring: add virtqueue_enable_cb_delayed_max

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

Avi Weiss <thnkslprpt@gmail.com>
    drm/exynos: hdmi: free EDID on connector update failure

Jiale Yao <yaojiale02@163.com>
    drm/exynos: fimd: handle runtime resume failure for DP clock

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix race in handle_essa()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix NULL ptr dereferences in case of gisa race

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: vsie: Fix improper shadowing of non-present host ptes

Christian Borntraeger <borntraeger@linux.ibm.com>
    KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: ucontrol: Do not mask -ENOMEM when translating

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Small miscellaneous CMMA fixes

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Properly adjust page size before calling _gmap_link()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Only allocate page table when cmma is enabled

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix soft-dirty handling in _gmap_link()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix race in gmap_clear_young_pte()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix race in _do_shadow_crste()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix potential leak in kvm_s390_get_io_int()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix noinstr for sie64a()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix minor UB issue

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix dat_split_crste()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix _crste_fc1()

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Fix *_test_and_clear_softdirty() functions

Claudio Imbrenda <imbrenda@linux.ibm.com>
    KVM: s390: Disallow 2G pages for guests up to 2G

Dan Carpenter <dan@pereq.eu>
    KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation

Dan Carpenter <dan@pereq.eu>
    KVM: arm64: nv: Fix AT emulation for TCR2_EL1

Marc Zyngier <maz@kernel.org>
    KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size

Dan Carpenter <dan@pereq.eu>
    KVM: arm64: nv: Reset MMIO state when committing a nested exception

Kajetan Puchalski <kajetan.puchalski@arm.com>
    KVM: arm64: Mark HACR_EL2 as non-VNCR

Dan Carpenter <dan@pereq.eu>
    KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden

Mark Brown <broonie@kernel.org>
    KVM: arm64: Handle trapped reads of SCTLR2_EL2

Marc Zyngier <maz@kernel.org>
    KVM: arm64: Fix fault reporting when the walk configuration is invalid

Ben Avison <bavison@riscosopen.org>
    KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1

Fuad Tabba <fuad.tabba@linux.dev>
    KVM: arm64: Fix THP block mapping when the PMD level is folded

Aashish Sharma <aashish@aashishsharma.net>
    KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()

Sean Christopherson <seanjc@google.com>
    KVM: x86: Cancel the HV timer when updating the divide count

Sean Christopherson <seanjc@google.com>
    KVM: x86: Fully reset APIC timer when disarming/postponing deadline/expiration

Sean Christopherson <seanjc@google.com>
    KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer IRQ

Sean Christopherson <seanjc@google.com>
    KVM: x86: Explicitly cancel the hypervisor timer on writes to MSR_IA32_TSC_DEADLINE

Josef Bacik <josef@toxicpanda.com>
    KVM: x86: Cancel the hypervisor timer before the local APIC's hrtimer

Sean Christopherson <seanjc@google.com>
    KVM: x86: Force one-shot if the guest puts the local APIC timer into a reserved mode

Sean Christopherson <seanjc@google.com>
    KVM: x86: Compute the LVTT mask on-demand

Sean Christopherson <seanjc@google.com>
    KVM: x86: Don't fall back to hrtimer when switching from hrtimer to hv timer

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Allocate shadow paging metadata under slots_lock, not slots_arch_lock

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Allocate shadow paging metadata only from core KVM_RUN loop

Patrick Lister <patrick.lister.dev@gmail.com>
    ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers

Timo Keller <tkeller@linux.ibm.com>
    s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

Timo Keller <tkeller@linux.ibm.com>
    s390/uvdevice: Fix UVC bit for retrieve secret ioctl

Markus Klotzbuecher <mk@mkio.de>
    spi: omap2-mcspi: align the K3 DMA transfer limit

Nathan Chancellor <nathan@kernel.org>
    kbuild: Move clang's -Wunsequenced-volatile to W=2

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: Report the full SDMA firmware version

Yongqiang Sun <Yongqiang.Sun@amd.com>
    drm/amdkfd: reject KFD fd inherited across execve

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: Fix overlapping MQD update flags

William Palacek <William.Palacek@amd.com>
    drm/amdkfd: fix eviction of a secondary context used after execve()

Priya Hosur <Priya.Hosur@amd.com>
    drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Priya Hosur <Priya.Hosur@amd.com>
    drm/amdkfd: bound APU available memory by host available memory

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset

Suyuan Wang <stevewong@hust.edu.cn>
    drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Ce Sun <cesun102@amd.com>
    drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Michael Chen <michael.chen@amd.com>
    drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Yinjie Yao <yinjie.yao@amd.com>
    drm/amdgpu: clear ring backup pointer on init failure

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Offset the DSC fairness vars by link in the MST loops

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Give an unallocated MST payload no old time slots

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits

Tom Chung <chiahsuan.chung@amd.com>
    drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window

Deshui Guo <deshui.guo@amd.com>
    drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Frank Min <Frank.Min@amd.com>
    drm/amdgpu/gfx12: fix mutex unlock position for ucode loading

Frank Min <Frank.Min@amd.com>
    drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading

Alex Deucher <alexander.deucher@amd.com>
    drm/amdgpu/gfx11: disable gfx pipe1 support

Frank Min <Frank.Min@amd.com>
    drm/amdgpu/gfx11: fix mutex unlock position for ucode loading

Asad Kamal <asad.kamal@amd.com>
    drm/amd/pm: fix hwmon power1_input above 2147 W

Andre Eikmeyer <dev@deq.rocks>
    drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Wentao Liang <vulab@iscas.ac.cn>
    drm/exynos: dpi: fix panel node reference leak

Luca Ceresoli <luca.ceresoli@bootlin.com>
    drm/bridge: ite-it66121: fix silent probe regression due to reset timing

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell

Hamza Mahfooz <hamza@kernel.org>
    drm/hyperv: wait for flip_done instead of vblanks in commit tail

Prike Liang <Prike.Liang@amd.com>
    drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

Tao Cui <cuitao@kylinos.cn>
    LoongArch: Use pmdp_get() in spurious_fault()

Tao Cui <cuitao@kylinos.cn>
    LoongArch: Use larch_insn_read() for the step target instruction

Haoyu Sun <shyliuli@aosc.io>
    LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Tiezhu Yang <yangtiezhu@loongson.cn>
    LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()

Shirong Qu <qc_n3ep@outlook.com>
    LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()

Hanlu Li <lihanlu@loongson.cn>
    LoongArch: Handle faults when saving and restoring FTOP

Tao Cui <cuitao@kylinos.cn>
    LoongArch: Fix return address offset in function graph tracing

Tiezhu Yang <yangtiezhu@loongson.cn>
    LoongArch: Fix preemptible warnings from smp_processor_id()

George Guo <guodongtai@kylinos.cn>
    LoongArch: Fix PCALA64 relocations across a page in modules

Xuanlin Chen <hanbings@hanbings.io>
    LoongArch: Fix off-by-one in bt_address() exception vector check

Tiezhu Yang <yangtiezhu@loongson.cn>
    LoongArch: Fix breakpoint slot reusing between single-step and hbp

Haoyu Sun <shyliuli@aosc.io>
    LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames

Tiezhu Yang <yangtiezhu@loongson.cn>
    LoongArch: Call fixup_exception() for unaligned accesses

George Guo <guodongtai@kylinos.cn>
    LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores

Haoyu Sun <shyliuli@aosc.io>
    LoongArch: Avoid livelock when saving sctx_info in signal frame

Vitor Soares <vitor.soares@toradex.com>
    pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: arm: Unregister SCPI domains on removal

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: actions: Fix potential stale domains on probe failure

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: ti: Unregister TI SCI power domains on removal

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: sunxi: Unregister D1 PPU domains on driver removal

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: starfive: Fix potential stale domains on probe failure

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    pmdomain: samsung: Fix potential stale domain on probe failure

Arun Iyengar <aiyengar1990@gmail.com>
    pmdomain: rockchip: remove subdomain links before the domains on error

Jiawen Liu <liu1298662399@gmail.com>
    pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Jiawen Liu <liu1298662399@gmail.com>
    pmdomain: imx: gpc: Abort power-on on reset clock failure

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't resend data acked without MPTCP opts

Chris Mason <mason@kernel.org>
    mptcp: stop resending data to a peer that fell back

Chris Mason <mason@kernel.org>
    mptcp: do not fallback while old data is in flight

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: start close timeout on initial sf shutdown

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: send the infinite map in a single segment

Chris Mason <mason@kernel.org>
    mptcp: drop non-MP_JOIN cookie ACKs on PM listeners

Chris Mason <mason@kernel.org>
    mptcp: close a subflow reset for a bad mapping

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: reset the subflow on abort after fallback

Chris Mason <mason@kernel.org>
    mptcp: arm the rtx timer if a push leaves data behind

Rosen Penev <rosenp@gmail.com>
    watchdog: orion: apply a new pretimeout immediately

Rosen Penev <rosenp@gmail.com>
    watchdog: orion: clear pending timer events when stopping on Armada

Kazuki Shimizu <kazubu@jtime.net>
    watchdog: realtek_otto: do not sleep in the restart handler

Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
    watchdog: qcom: do not modify the platform resource in probe

Alice Guo <alice.guo@nxp.com>
    watchdog: imx2_wdt: Allow deferred probe

Stefan Ghetu <stefan.ghetu@nxp.com>
    watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup

Stefan Ghetu <stefan.ghetu@nxp.com>
    watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data

Rosen Penev <rosenp@gmail.com>
    watchdog: booke_wdt: wait for the other CPUs to update the watchdog

Rosen Penev <rosenp@gmail.com>
    watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog

Dragos Tatulea <dtatulea@nvidia.com>
    vdpa/mlx5: Don't flush the workqueue under reslock

Dragos Tatulea <dtatulea@nvidia.com>
    vdpa/mlx5: Increase the maximum virtqueue size

Dragos Tatulea <dtatulea@nvidia.com>
    vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add

Vladimir Petrzhikovskii <vladimir@dfb.sh>
    vdpa/mlx5: Bound the KLM count of the user MR

Sanman Pradhan <psanman@juniper.net>
    i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain

Sanman Pradhan <psanman@juniper.net>
    i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()

Sebastian Reichel <sebastian.reichel@collabora.com>
    i2c: rk3x: Do not sleep in atomic polling transfers

Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
    i2c: mxs: terminate and unmap DMA before releasing bounce buffer

Ian Rogers <irogers@google.com>
    i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()

Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
    i2c: mediatek: reset hardware before unmapping and freeing DMA buffers

Mehmet Fide <mehmet.fide@screeningeagle.com>
    i2c: imx: do not carry the interrupt status over to the next transfer

Swark Yang <syang@axiado.com>
    i2c: cadence: Preserve control register settings when clearing slave FIFO

Sven Schnelle <svens@linux.ibm.com>
    s390/kprobes: Ignore exceptions from user space

Sven Schnelle <svens@linux.ibm.com>
    s390/probes: Blacklist functions to avoid recursion

Tristan Madani <tristan@talencesecurity.com>
    s390/tape: Cancel delayed work on device removal

Sven Schnelle <svens@linux.ibm.com>
    s390/dis: Mark insn_length() __always_inline

Lee Jones <lee@kernel.org>
    firewire: ohci: Cancel isochronous work before freeing context

Ian Rogers <irogers@google.com>
    perf/core: Fix stuck rotate_disable on fork() inheritance error

Mario Limonciello <mario.limonciello@amd.com>
    Revert "usb: pci-quirks: always assert xHCI OS ownership"

Yuho Choi <oss.patchbox@gmail.com>
    Revert "i2c: virtio: Avoid hang by using interruptible completion wait"

Lee Jones <lee@kernel.org>
    watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume

Artem Shimko <a.shimko.dev@gmail.com>
    watchdog: dw_wdt: manage reset line during system suspend/resume

Lee Jones <lee@kernel.org>
    watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: return EOF after a DATA_FIN, as TCP does

Quanye Yang <quanyeyang@proton.me>
    mptcp: annotate lockless access to sk->sk_err

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix forget leak on submount unmount

Miklos Szeredi <mszeredi@redhat.com>
    fuse: don't take a lookup count on the root inode

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix DAX range leak on unmount

Miklos Szeredi <mszeredi@redhat.com>
    fuse: use "vdax" naming for virtiofs DAX

Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
    misc: fastrpc: make put_work scheduling lock-free

Sanman Pradhan <psanman@juniper.net>
    nvmem: core: reject reads and writes beyond the device size

James Hilliard <james.hilliard1@gmail.com>
    nvmem: retain the provider node until device release

Anandu Krishnan E <anandu.e@oss.qualcomm.com>
    misc: fastrpc: fix context leak and hang on signal-interrupted invoke

Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
    misc: fastrpc: fix init ordering race in rpmsg probe

Jeremy Dean Clifton <deaner92@yahoo.com>
    Bluetooth: hci_conn: Refuse new connections once HCI_UP is cleared

Nils Büchner <nils@buechner.me>
    pmdomain: mediatek: Don't power off default-off domains in probe cleanup

Tejun Heo <tj@kernel.org>
    sched_ext: Fix the stall watchdog testing and blaming the wrong sched under bypass

Austin Schuh <austin.linux@gmail.com>
    io_uring/futex: return a wait's data to the cache when it fails to arm

Nickolai Zeldovich <nickolai@csail.mit.edu>
    io_uring/waitid: return -EAGAIN for a non-blocking pidfd

Hui Peng <benquike@gmail.com>
    io_uring/rsrc: fix accounting for cloned buffers with huge pages

Hui Peng <benquike@gmail.com>
    io_uring: check for room before posting the dummy skip CQE

Andrea Righi <arighi@nvidia.com>
    sched_ext: Queue the kick_sync wait from set_next_task_scx()

chenglong ma <longpareto@gmail.com>
    vduse: don't set VM_IO on the domain file mapping

David Carlier <devnexen@gmail.com>
    tracing/syscalls: Fix the user string argument of kexec_file_load

Nikolai Dokutovich <ndokutovich@gmail.com>
    uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()

Janis Edvarts Lacis <janislacis06@gmail.com>
    tun: reject iterators that are not user backed in NAPI frags mode

Paul Moses <p@1g4.org>
    tcp: reset congestion-control state when the route selects a new CA

Paul Moses <p@1g4.org>
    tcp: clear inherited congestion-control state for a cloned child

Hungyu Lin <dennylin0707@gmail.com>
    splice: also clear FMODE_NOWAIT for io_uring splice and sendfile

Kyuwon Cho <kyuwon.cho@skku.edu>
    splice: clamp an over-reported sendmsg result in splice_to_socket()

Anmeng Zhang <zhang.anmeng@zte.com.cn>
    riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr()

Nicolas Dichtel <nicolas.dichtel@6wind.com>
    pppox: drop queued packets on channel handoff

H. Nikolaus Schaller <hns@goldelico.com>
    pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group

Fang Xieyan <fangxy@xiaopeng.com>
    vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Jaeyeong Lee <lee@jaeyeong.cc>
    net: x25: serialize route updates with device teardown

Weiming Shi <bestswngs@gmail.com>
    net/sched: fix rate estimator use-after-free when clearing NOLOCK

Michael Greenberg <michael@greenberg.science>
    namei: don't count symlinks twice when a lookup restarts

Naman Jain <namjain@linux.microsoft.com>
    mshv_vtl: Recheck pending work with interrupts disabled

Zhenwen Liang <zhenwenliang@google.com>
    mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    macvlan: drop the conntrack entry of source-mode clones to fix a double free

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    macsec: drop the conntrack entry of delivered clones to fix a double free

Nathan Chancellor <nathan@kernel.org>
    lkdtm/bugs: Remove volatile from element_count

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tcp_metrics: use SipHash to fix remote infoleak of client addresses

Eric Hagberg <ehagberg@janestreet.com>
    ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Sasha Levin <sashal@kernel.org>
    ipv6: ioam6: skip inline insertion when the payload would not fit

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tcp: fix IPv4/IPv6 type confusion on receive

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

Eric Hagberg <ehagberg@janestreet.com>
    ipv4: igmp: do not send empty MODE_IS_INCLUDE records

Ido Schimmel <idosch@nvidia.com>
    ipmr: Fix use-after-free when resolving queued packets

Zizhen Liu <pointerliu@126.com>
    iomap: don't read iocb->ki_pos after queueing a simple direct read

Alastair D'Silva <alastair@d-silva.org>
    pmdomain: sunxi: pck600: Initialize pd->pck in probe

Nathan Chancellor <nathan@kernel.org>
    lkdtm/usercopy: Avoid unsequenced accesses to cache_size in lkdtm_usercopy_init()

Thorsten Blum <blum@kernel.org>
    init: fix early boot crash with bare initrd/initrdmem params

Bart Van Assche <bvanassche@acm.org>
    hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Minase Ray <nemu1.2500.o.o@gmail.com>
    hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Ayush Kumar <ayushkumar2.0ds@gmail.com>
    hwmon: (lm93) fix out-of-bounds read of lm93_interval_map

Guenter Roeck <linux@roeck-us.net>
    hwmon: (core) Only set show/store callbacks when permissions allow

Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
    hwmon: (aspeed-pwm-tacho) init cooling device before publishing

Syh-Xiong <1850029304@qq.com>
    hwmon: (adt7462) Handle TOCTOU in fan_show()

Ayush Kumar <ayushkumar2.0ds@gmail.com>
    hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space

Lee Jones <lee@kernel.org>
    gpiolib: Avoid undersized array bitmap in set fastpath

Lee Jones <lee@kernel.org>
    gpio: rockchip: Unregister gpiochip on pin-range lookup errors

Lee Jones <lee@kernel.org>
    gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

Ziheng Wei <zihengw03@163.com>
    gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

Lee Jones <lee@kernel.org>
    gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()

Guo Zihao <guozh23@xiaopeng.com>
    gpio: grgpio: reject irqmap values outside the uirqs array

Guo Zihao <guozh23@xiaopeng.com>
    gpio: grgpio: compare the irqmap size with the number of entries used

Lee Jones <lee@kernel.org>
    gpio: davinci: Validate ngpio against MAX_REGS_BANKS in davinci_gpio_probe()

Tian Xun Ng <tianxun.ng@bytedance.com>
    idpf: keep the mailbox up while tearing down vports on shutdown

Tian Xun Ng <tianxun.ng@bytedance.com>
    idpf: ignore link events once removal has started

Tian Xun Ng <tianxun.ng@bytedance.com>
    idpf: ignore Tx timestamp replies once removal has started

Song Yan <imeoer@gmail.com>
    ovl: do not revalidate disconnected real dentries

Chris Mason <mason@kernel.org>
    ovl: reject file handles with len below the header size

Chris Mason <mason@kernel.org>
    ovl: check ownership before changing system.* xattrs

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    Revert "gpiolib: remove redundant callback check"

Amir Goldstein <amir73il@gmail.com>
    ovl: do not report atomic write limits in statx

Pavee Zheng <pavee.zheng@gmail.com>
    writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Naman Jain <namjain@linux.microsoft.com>
    x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip

Luo Qiu <luoqiu@kylinsec.com.cn>
    platform/loongarch: laptop: Fix backlight device lifetime on unload

Nikolai Dokutovich <ndokutovich@gmail.com>
    uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()

Shakeel Butt <shakeel.butt@linux.dev>
    kernfs: check the active count only before a node's first activation

Eric Biggers <ebiggers@kernel.org>
    fsverity: Hold inode lock while building the Merkle tree

Marcin Mennemann <marcin@mennemann.net>
    fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files

Hamza Mahfooz <hamza@kernel.org>
    PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0

Yuho Choi <oss.patchbox@gmail.com>
    mshv: Don't free overlay pages after a failed unmap

Jiale Yao <yaojiale02@163.com>
    Drivers: hv: vmbus: prevent duplicate dynamic IDs

Jiale Yao <yaojiale02@163.com>
    Drivers: hv: vmbus: copy dynamic IDs before dropping the lock

Andrey Misiurov <amisiurov@cloudlinux.com>
    Drivers: hv: util: Fix transport teardown on util_probe() failure

Yige Jiang <yigejiang86@gmail.com>
    s390/zcrypt: Put the opened zcdn device in zcrypt_release()

Fei Yu <fei.yu@intel.com>
    crypto: iaa - Only set cache control when the device supports it

Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
    can: j1939: fix "struct j1939_ecu" refcount leak

Hungyu Lin <dennylin0707@gmail.com>
    can: gw: reject frame format changes in UID updates

Avishek Sen <x0rzavi@gmail.com>
    ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx

James Fu <james.fu@hp.com>
    ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed

Bradley Morgan <include@grrlz.net>
    kprobes: use DEFINE_DEBUGFS_ATTRIBUTE for the enabled knob

Hang Zhengyang <hang.zhengyang1010@gmail.com>
    sched_ext: Don't enable a task twice when it migrates during fork

Chris Bannister <kernel@cbannister.uk>
    rtnetlink: queue the rtnl_getlink() reply before releasing RTNL

Justin M. Forbes <jforbes@fedoraproject.org>
    crypto: algif_hash - Allow hmac(sha512) for unpriviledged users

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when rearranging skb frags

Lee Jones <lee@kernel.org>
    gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()

Wang Yechao <wang.yechao255@zte.com.cn>
    ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads


-------------

Diffstat:

 Documentation/filesystems/fsverity.rst             |   8 +-
 Documentation/networking/bridge.rst                |   5 +-
 Makefile                                           |   7 +-
 arch/arm/include/asm/fixmap.h                      |  10 +-
 arch/arm/mm/pv-fixup-asm.S                         |  10 +
 arch/arm/nwfpe/fpa11.h                             |   7 +-
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi     |   3 +-
 arch/arm64/include/asm/kvm_host.h                  |   1 +
 arch/arm64/include/asm/kvm_mmu.h                   |   1 -
 arch/arm64/kvm/arm.c                               |   5 +-
 arch/arm64/kvm/at.c                                |  66 ++++-
 arch/arm64/kvm/emulate-nested.c                    |   2 +-
 arch/arm64/kvm/guest.c                             |   2 +-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h         |  37 ++-
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c                 |  12 +-
 arch/arm64/kvm/mmu.c                               |  10 +-
 arch/arm64/kvm/nested.c                            |   9 +-
 arch/arm64/kvm/sys_regs.c                          |   6 +-
 arch/loongarch/include/asm/hw_breakpoint.h         |   4 +-
 arch/loongarch/kernel/cacheinfo.c                  |   8 +-
 arch/loongarch/kernel/ftrace.c                     |   2 +-
 arch/loongarch/kernel/hw_breakpoint.c              |  18 +-
 arch/loongarch/kernel/kgdb.c                       |   7 +-
 arch/loongarch/kernel/lbt.S                        |   4 +-
 arch/loongarch/kernel/module.c                     |  33 ++-
 arch/loongarch/kernel/ptrace.c                     |   7 +
 arch/loongarch/kernel/signal.c                     |  52 ++--
 arch/loongarch/kernel/traps.c                      |  32 ++-
 arch/loongarch/kernel/unaligned.c                  |   4 +
 arch/loongarch/kernel/unwind_orc.c                 |   2 +-
 arch/loongarch/mm/fault.c                          |   2 +-
 arch/loongarch/mm/tlb.c                            |  22 +-
 arch/loongarch/net/bpf_jit.c                       |  16 +-
 arch/loongarch/net/bpf_jit.h                       |   6 +-
 arch/riscv/kernel/stacktrace.c                     |   5 +-
 arch/s390/include/asm/dis.h                        |   2 +-
 arch/s390/include/asm/kprobes.h                    |   7 +-
 arch/s390/include/asm/kvm_host_s390.h              |   7 +-
 arch/s390/include/uapi/asm/uvdevice.h              |   2 +-
 arch/s390/kernel/kprobes.c                         |   3 +
 arch/s390/kvm/gmap/dat.c                           |   5 +-
 arch/s390/kvm/gmap/dat.h                           |   5 +-
 arch/s390/kvm/gmap/faultin.c                       |  27 +-
 arch/s390/kvm/gmap/gmap.c                          | 167 +++++++++---
 arch/s390/kvm/gmap/gmap.h                          |   1 +
 arch/s390/kvm/gmap/kvm_mmu.c                       |  10 +-
 arch/s390/kvm/s390/gaccess.c                       |   5 +-
 arch/s390/kvm/s390/interrupt.c                     |  67 +++--
 arch/s390/kvm/s390/priv.c                          |  32 ++-
 arch/s390/kvm/s390/s390.c                          |  28 +-
 arch/s390/kvm/s390/vsie.c                          |   3 +-
 arch/s390/lib/probes.c                             |  35 ++-
 arch/x86/events/intel/uncore.c                     |   2 +-
 arch/x86/hyperv/irqdomain.c                        |   1 +
 arch/x86/kvm/cpuid.c                               |   8 +-
 arch/x86/kvm/lapic.c                               |  80 ++++--
 arch/x86/kvm/lapic.h                               |   1 -
 arch/x86/kvm/mmu.h                                 |  14 +
 arch/x86/kvm/mmu/mmu.c                             |  32 ++-
 arch/x86/kvm/mmu/page_track.c                      |   4 +-
 arch/x86/kvm/x86.c                                 |   4 +
 block/bdev.c                                       |   2 +-
 crypto/algif_hash.c                                |   2 +-
 drivers/accel/qaic/qaic_data.c                     |   4 +-
 drivers/acpi/riscv/cppc.c                          |  28 +-
 drivers/amba/bus.c                                 |   6 +-
 drivers/crypto/intel/iaa/iaa_crypto.h              |   3 +
 drivers/crypto/intel/iaa/iaa_crypto_main.c         |  16 +-
 drivers/crypto/nx/nx-common-powernv.c              |   5 +-
 drivers/firewire/ohci.c                            |   1 +
 drivers/firewire/sbp2.c                            |  34 ++-
 drivers/gpio/gpio-davinci.c                        |   6 +-
 drivers/gpio/gpio-grgpio.c                         |  21 +-
 drivers/gpio/gpio-mpsse.c                          |  12 +-
 drivers/gpio/gpio-mvebu.c                          |  85 +++++--
 drivers/gpio/gpio-nomadik.c                        |   2 +-
 drivers/gpio/gpio-pcie-idio-24.c                   |  12 +-
 drivers/gpio/gpio-rockchip.c                       |  12 +-
 drivers/gpio/gpio-uniphier.c                       |   9 +-
 drivers/gpio/gpiolib-acpi-core.c                   |  15 +-
 drivers/gpio/gpiolib.c                             |  77 ++++--
 drivers/gpio/gpiolib.h                             |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         |  10 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |   8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   |  24 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |   3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |  23 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |   2 +-
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |  19 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |   7 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |   8 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |  17 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   8 +
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |   2 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |   9 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |   6 +
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    |  64 +++--
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |  26 +-
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 |  31 ++-
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    |  56 ++++
 drivers/gpu/drm/bridge/ite-it66121.c               |   2 +
 drivers/gpu/drm/drm_edid.c                         |   2 +-
 drivers/gpu/drm/drm_vblank.c                       |  16 +-
 drivers/gpu/drm/exynos/exynos_dp.c                 |  41 +--
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |   7 +-
 drivers/gpu/drm/exynos/exynos_drm_fimd.c           |  10 +-
 drivers/gpu/drm/exynos/exynos_drm_gem.c            |   2 +-
 drivers/gpu/drm/exynos/exynos_drm_plane.c          |   7 +
 drivers/gpu/drm/exynos/exynos_drm_scaler.c         |   4 +-
 drivers/gpu/drm/exynos/exynos_hdmi.c               |   4 +-
 drivers/gpu/drm/hyperv/hyperv_drm_modeset.c        |  24 ++
 drivers/gpu/drm/i915/display/skl_scaler.c          |   2 +-
 drivers/gpu/drm/i915/i915_perf.c                   |  24 +-
 .../nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |   9 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |   2 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  |  16 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c    |  64 +++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |   1 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c  |  12 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c      |  16 +-
 drivers/gpu/drm/vkms/vkms_formats.c                |  11 +-
 drivers/gpu/drm/xe/xe_guc_log.c                    |  83 +++---
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  12 +-
 drivers/gpu/drm/xe/xe_late_bind_fw.c               |  12 +-
 drivers/hv/hv_kvp.c                                |   5 +-
 drivers/hv/hv_snapshot.c                           |   5 +-
 drivers/hv/mshv_root_hv_call.c                     |  28 +-
 drivers/hv/mshv_vtl_main.c                         |   4 +
 drivers/hv/vmbus_drv.c                             |  52 ++--
 drivers/hwmon/adm1029.c                            |   6 +-
 drivers/hwmon/adt7462.c                            |  14 +-
 drivers/hwmon/aspeed-pwm-tacho.c                   |   6 +-
 drivers/hwmon/hwmon.c                              |   6 +-
 drivers/hwmon/lm93.c                               |   3 +-
 drivers/hwmon/max6639.c                            |   2 +
 drivers/hwmon/npcm750-pwm-fan.c                    |   8 +-
 drivers/i2c/busses/i2c-cadence.c                   |   3 +-
 drivers/i2c/busses/i2c-imx.c                       |  43 ++--
 drivers/i2c/busses/i2c-mlxbf.c                     |  11 +-
 drivers/i2c/busses/i2c-mt65xx.c                    |  36 +--
 drivers/i2c/busses/i2c-mxs.c                       |  11 +-
 drivers/i2c/busses/i2c-rk3x.c                      |   2 +-
 drivers/i2c/busses/i2c-virtio.c                    |  15 +-
 drivers/i2c/muxes/i2c-mux-pca954x.c                |  12 +-
 drivers/misc/fastrpc.c                             | 282 +++++++++++++++------
 drivers/misc/lkdtm/bugs.c                          |   6 +-
 drivers/misc/lkdtm/usercopy.c                      |  28 +-
 drivers/net/ethernet/broadcom/bgmac.c              |  13 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  47 +++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c         |   3 +-
 drivers/net/ethernet/intel/idpf/idpf.h             |  10 +-
 drivers/net/ethernet/intel/idpf/idpf_lib.c         |  12 +-
 drivers/net/ethernet/intel/idpf/idpf_main.c        |  11 +
 drivers/net/ethernet/intel/idpf/idpf_ptp.c         |  16 +-
 drivers/net/ethernet/intel/idpf/idpf_txrx.c        |  71 ++++--
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c    |  49 +++-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.h    |   1 +
 .../net/ethernet/intel/idpf/idpf_virtchnl_ptp.c    |   3 +-
 drivers/net/ethernet/intel/igb/igb_xsk.c           |   3 +-
 drivers/net/ethernet/intel/igc/igc_main.c          |   3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c       |   3 +-
 .../net/ethernet/marvell/octeontx2/af/cn20k/npc.c  |   3 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  13 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c   |  13 +-
 drivers/net/macsec.c                               |   3 +
 drivers/net/macvlan.c                              |   2 +
 drivers/net/ppp/pppoe.c                            |   2 +
 drivers/net/ppp/pppox.c                            |  48 +++-
 drivers/net/tap.c                                  |   2 +
 drivers/net/tun.c                                  |  16 +-
 drivers/net/tun_vnet.h                             |   3 +-
 drivers/net/veth.c                                 |  30 ++-
 drivers/nvdimm/virtio_pmem.c                       |   1 +
 drivers/nvmem/core.c                               |  11 +-
 drivers/pci/controller/dwc/pcie-designware.c       |   3 +-
 drivers/pci/controller/pci-hyperv.c                |  11 +-
 drivers/pinctrl/pinctrl-ingenic.c                  |   2 +-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |  58 +++++
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |   1 +
 drivers/platform/loongarch/loongson-laptop.c       |  25 +-
 drivers/pmdomain/actions/owl-sps.c                 |  14 +-
 drivers/pmdomain/arm/scpi_pm_domain.c              |  41 ++-
 drivers/pmdomain/imx/gpc.c                         |  28 +-
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c             |  29 ++-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       |   5 +-
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  11 +
 drivers/pmdomain/rockchip/pm-domains.c             |  33 +++
 drivers/pmdomain/samsung/exynos-pm-domains.c       |  19 +-
 drivers/pmdomain/starfive/jh71xx-pmu.c             |  13 +-
 drivers/pmdomain/sunxi/sun20i-ppu.c                |  20 +-
 drivers/pmdomain/sunxi/sun55i-pck600.c             |   1 +
 drivers/pmdomain/ti/ti_sci_pm_domains.c            |  22 +-
 drivers/reset/core.c                               |  12 +-
 drivers/s390/char/tape_core.c                      |   1 +
 drivers/s390/char/uvdevice.c                       |   2 +-
 drivers/s390/cio/vfio_ccw_ops.c                    |   8 +
 drivers/s390/crypto/zcrypt_api.c                   |  17 +-
 drivers/spi/spi-omap2-mcspi.c                      |   3 +-
 drivers/usb/host/pci-quirks.c                      |  13 +-
 drivers/vdpa/mlx5/core/mlx5_vdpa.h                 |   2 +-
 drivers/vdpa/mlx5/core/mr.c                        |  23 +-
 drivers/vdpa/mlx5/net/mlx5_vnet.c                  |  18 +-
 drivers/vdpa/vdpa_user/iova_domain.c               |   2 +-
 drivers/vhost/vdpa.c                               |   5 +-
 drivers/virtio/virtio_balloon.c                    |  59 ++++-
 drivers/virtio/virtio_ring.c                       | 127 ++++++++++
 drivers/watchdog/booke_wdt.c                       |  33 ++-
 drivers/watchdog/dw_wdt.c                          |  50 +++-
 drivers/watchdog/imx2_wdt.c                        |  30 ++-
 drivers/watchdog/octeon-wdt-main.c                 |  59 ++++-
 drivers/watchdog/orion_wdt.c                       | 127 +++++++---
 drivers/watchdog/qcom-wdt.c                        |   9 +-
 drivers/watchdog/realtek_otto_wdt.c                |   2 +-
 fs/autofs/autofs_i.h                               |   4 +-
 fs/autofs/expire.c                                 |  13 +-
 fs/autofs/inode.c                                  |   1 +
 fs/fs-writeback.c                                  |   7 +-
 fs/fuse/dax.c                                      |   2 +-
 fs/fuse/dir.c                                      |   2 +-
 fs/fuse/file.c                                     |  12 +-
 fs/fuse/fuse_i.h                                   |   4 +-
 fs/fuse/inode.c                                    |  60 +++--
 fs/fuse/iomode.c                                   |   2 +-
 fs/internal.h                                      |   1 +
 fs/iomap/direct-io.c                               |  46 ++--
 fs/kernfs/dir.c                                    |  37 ++-
 fs/kernfs/file.c                                   |  13 +-
 fs/locks.c                                         |   3 +
 fs/mnt_idmapping.c                                 |  37 +++
 fs/namei.c                                         |  11 +
 fs/ntfs3/dir.c                                     |   5 +-
 fs/ntfs3/file.c                                    |   4 +-
 fs/open.c                                          |   6 +
 fs/overlayfs/inode.c                               |  12 +
 fs/overlayfs/namei.c                               |   3 +-
 fs/overlayfs/super.c                               |   6 +-
 fs/overlayfs/xattrs.c                              |   8 +
 fs/pidfs.c                                         |   6 +-
 fs/read_write.c                                    |   1 +
 fs/splice.c                                        |  22 +-
 fs/verity/enable.c                                 |  83 +++---
 include/linux/fsverity.h                           |   9 +-
 include/linux/hyperv.h                             |   1 +
 include/linux/if_pppox.h                           |   4 +
 include/linux/mm.h                                 |   5 +
 include/linux/mnt_idmapping.h                      |   1 +
 include/linux/nospec.h                             |   8 +-
 include/linux/virtio.h                             |   2 +
 include/net/libeth/tx.h                            |   8 +-
 include/net/libeth/xdp.h                           |   9 +-
 include/net/libeth/xsk.h                           |   6 +-
 include/net/pkt_cls.h                              |  10 +-
 include/net/xsk_buff_pool.h                        |   3 +-
 include/uapi/linux/vduse.h                         |   6 +-
 init/do_mounts_initrd.c                            |   3 +
 io_uring/futex.c                                   |   6 +-
 io_uring/io_uring.c                                |   3 +
 io_uring/rsrc.c                                    |  42 ++-
 io_uring/waitid.c                                  |   4 +
 kernel/events/core.c                               |  14 +-
 kernel/events/uprobes.c                            |  24 +-
 kernel/fork.c                                      |   2 +
 kernel/kprobes.c                                   | 213 +++++++++++-----
 kernel/sched/ext/ext.c                             |  96 ++++---
 kernel/sched/ext/sub.c                             |  27 +-
 kernel/sched/sched.h                               |   3 +-
 kernel/trace/trace_events.c                        |   5 +-
 kernel/trace/trace_syscalls.c                      |   6 +-
 kernel/tsacct.c                                    |   6 +-
 lib/bootconfig.c                                   |   7 +
 mm/huge_memory.c                                   |   6 +-
 net/8021q/vlan_dev.c                               |  36 +++
 net/bluetooth/hci_conn.c                           |   9 +
 net/bridge/br_netfilter_hooks.c                    |  33 ++-
 net/can/gw.c                                       |   4 +-
 net/can/j1939/bus.c                                |   4 +
 net/core/dev.c                                     |   1 +
 net/core/gso.c                                     |   4 +
 net/core/rtnetlink.c                               |  32 ++-
 net/core/skbuff.c                                  |  42 ++-
 net/core/xdp.c                                     |  40 ++-
 net/ipv4/igmp.c                                    |   3 +-
 net/ipv4/inet_connection_sock.c                    |   3 +
 net/ipv4/inet_hashtables.c                         |  12 +-
 net/ipv4/ip_input.c                                |   7 +-
 net/ipv4/ipmr.c                                    |   5 +
 net/ipv4/route.c                                   |   3 +-
 net/ipv4/tcp.c                                     |   8 +
 net/ipv4/tcp_input.c                               |   5 +-
 net/ipv4/tcp_ipv4.c                                |  28 ++
 net/ipv4/tcp_metrics.c                             |  49 ++--
 net/ipv4/tcp_minisocks.c                           |   4 +
 net/ipv4/tcp_offload.c                             |   3 +
 net/ipv4/tcp_output.c                              |  25 +-
 net/ipv4/udp.c                                     |  15 +-
 net/ipv4/udp_offload.c                             |   3 +
 net/ipv6/ioam6_iptunnel.c                          |   8 +-
 net/ipv6/ip6_input.c                               |   5 +-
 net/ipv6/mcast.c                                   |   3 +-
 net/ipv6/tcp_ipv6.c                                |   6 +
 net/ipv6/tcpv6_offload.c                           |   3 +
 net/ipv6/udp_offload.c                             |   3 +
 net/mptcp/mib.h                                    |   2 +-
 net/mptcp/options.c                                |  19 ++
 net/mptcp/protocol.c                               | 130 ++++++++--
 net/mptcp/protocol.h                               |  13 +-
 net/mptcp/subflow.c                                |  25 +-
 net/packet/af_packet.c                             |   3 +
 net/sched/cls_flower.c                             |  12 +-
 net/sched/sch_api.c                                |   8 +-
 net/sched/sch_taprio.c                             |   8 +
 net/tipc/name_distr.c                              |   1 -
 net/tipc/node.c                                    |   7 +-
 net/tls/tls_device_fallback.c                      |   2 +
 net/x25/af_x25.c                                   |   1 +
 net/x25/x25_route.c                                |   6 +-
 net/xdp/xsk.c                                      |  27 +-
 net/xdp/xsk_buff_pool.c                            |   2 +-
 scripts/Makefile.warn                              |   1 +
 scripts/bash-completion/make                       |   1 +
 scripts/kconfig/merge_config.sh                    |   5 +-
 sound/hda/codecs/realtek/alc269.c                  |   5 +
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c      |   6 +-
 sound/soc/fsl/fsl_sai.c                            |   5 +-
 sound/soc/soc-ops.c                                |   9 +-
 tools/bootconfig/main.c                            |   9 +-
 tools/bootconfig/test-bootconfig.sh                |  52 ++++
 tools/hv/hv_kvp_daemon.c                           |  15 +-
 341 files changed, 4243 insertions(+), 1499 deletions(-)


