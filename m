Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379054;
	b=ducoGMGwjcnEYQmHBgERora4QUBaFvewMkUxicQjC0k8J2zTbs3mv5MLrDmWXNWlUlyB
	 YqYbqJdQqqUTF7cXYcHKjML0LA3TOsED/oZIRAMA4t2Sj/ABs2cMbKZ2isBa14AUTL9pa
	 7TECWiCRkTThoiw+V4KNPi4bLPWmnZxvE6YSxCNzO74d5HQf/ihhPkGNGAHSJHYVzJuVq
	 9b6KQSFTsFoDVhnCHkvMLGhW1LW3ApJvJcGT+9tankh5HHPs6KoFUkbGTcXDgaRItt7Bv
	 P0bOzONSJ+9ETm/ptaZkDlQfxeCjT9SOx+Ff/sjXL8YyLGE7hTOLoYKu/RDV8vxscnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=uTaKTSiIcy8WCE4GCEQl0WODyptw1D2GljeUaSZ1yrw=;
	b=dZwDHcN7X+k8lXpWnjC+Dzf6qbqTE85HQpRcfP7lPw+DN/Lmjev8PuuDH6cF8fesn576
	 M8bX1nKzbz3i1zIaHhooMUT7E/Vl7Nbq8x3Ui+/4XPxnrL2XqSyJ6HZOd7KWuiyXXyfe7
	 GDgl9+BIMSRYmouACCRnABDU2zWkZAlxCMGYuvD8whtyJj7p5p9v560xiMdxThKWRNalA
	 1g36qKi3IsUKeH3mf3hamVv4g6/HS4W5EafkLZCEMPrFw9yDy2qXzFK+Ud8BgvYT3I81n
	 /0wRo8RbEQeZotWI/Zp8glvsTT5n3ZldfYoijVcbv6sJvSWWvqcnG3Fme+a3ii6Wc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0Gm6m8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EE606A333;
	Fri,  4 Dec 2026 10:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h0Gm6m8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8E51F000CE;
	Fri,  4 Dec 2026 10:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379053;
	bh=uTaKTSiIcy8WCE4GCEQl0WODyptw1D2GljeUaSZ1yrw=;
	h=From:To:Cc:Subject:Date;
	b=h0Gm6m8iBOtGexZ73Cf1JL6YL9lNpiow6PZrB0sh3ZHbuBL3JYQjueDFcBcs4kDlK
	 CUtuyZWS3O9/hy5muODUuTrbKYSjEnNq6jC3Cv17fDArNb71luH8PQFJJxwXtRlDfw
	 0Y9yjcptzi8L0uQUfcVTRSaI3Oxd7wHYQwPb5C1k=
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
Subject: [PATCH 6.18 000/703] 6.18.67-rc1 review
Date: Fri,  4 Dec 2026 18:58:19 +0900
Message-ID: <20261204100627.522266145@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.18.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.18.67-rc1
X-KernelTest-Deadline: 2026-12-06T10:06+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.18.67 release.
There are 703 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.18.67-rc1

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't spend read retries on reads cut short by a reconnect

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't give up writeback on the first replayable error

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't retry failed writes forever regardless of mount options

Paulo Alcantara <pc@manguebit.org>
    smb: client: let umount -f abort retried reads and writes

Christopher Lusk <clusk@northecho.dev>
    smb: client: set replay flag on the read send-error retry path

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-pool: release CMA pages on atomic_pool_expand() error path

Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
    dma-pool: fix page leak in atomic_pool_expand() cleanup

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE

Yao Yiqi <yaoyiqi3@huawei.com>
    fbcon: Avoid cancel_delayed_work_sync() in atomic context

Leon Ming <leonming@meta.com>
    fuse: set dentry epoch before making the dentry visible

Hanson Wang <hanson.wang@ugreen.com>
    drm/i915/dsb: Realign GOSUB only for QW slots 6 and 7

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Clear CFF state on flip flush

Imre Deak <imre.deak@intel.com>
    drm/i915/ptl+: Fix TypeC detection for eDP on port B

Imre Deak <imre.deak@intel.com>
    drm/i915/tc: Add separate intel_tc_phy_port_to_tc() for TC DDI/PHY ports

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Fei Yu <fei.yu@intel.com>
    drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/xe/dma-buf: Validate BOs on export to charge the exporter

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/xe: Don't abort the shrinker walk on -EBUSY

Shuicheng Lin <shuicheng.lin@intel.com>
    drm/xe/shrinker: Take a runtime PM ref before shrinking non-system memory

Tejas Upadhyay <tejas.upadhyay@intel.com>
    drm/xe/xe3p_lpg: flush shrinker bo cachelines manually

Paul Menzel <pmenzel@molgen.mpg.de>
    drm/amd/display: Don't warn about vendor infoframe for non-infoframe sinks

Davey Hughes <davidralphhughes@gmail.com>
    drm/amd/display: Keep FreeSync flip timing across plane resets

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Look up the async page flip fence before committing the flip

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Rebuild the V3D interrupt mask on every power transition

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate backup buffer size in command buffer processing

Chen, Junjia <junjia.chen@intel.com>
    drm/xe: Unwrap sync fences before adding them as job dependencies

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: update internal warning and bug_on code

Aleksandr Loktionov <aleksandr.loktionov@intel.com>
    i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Filip Balluch <fballuch@redhat.com>
    i40e: fix freeing of TX rings on RX allocation failure

Günther Noack <gnoack3000@gmail.com>
    landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Zi Yan <ziy@nvidia.com>
    mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()

Kuniyuki Iwashima <kuniyu@google.com>
    mm/kasan: detect double-free involving kfree_rcu_sheaf()

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/vma: undo userfaultfd unmap preparation when unmapping fails

Amit Machhiwal <amachhiw@linux.ibm.com>
    ring-buffer: Do not check si_mem_available() before deferred init completes

Marek Szyprowski <m.szyprowski@samsung.com>
    riscv: mm: reserve the DTB before scanning reserved memory

Muchun Song <muchun.song@linux.dev>
    riscv/mm: fix hotplug page-table destructor handling

Jisheng Zhang <jszhang@kernel.org>
    riscv: convert pgtable_l4|l5_enabled to inline function

Mike Rapoport (Microsoft) <rppt@kernel.org>
    userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Umang Pokhriyal <umangpokhriyall@gmail.com>
    userfaultfd: validate the whole range before changing write protection

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: use GFP_KERNEL for PR allocations

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: sysfs: Propagate runtime PM resume errors

Can Guo <can.guo@oss.qualcomm.com>
    scsi: ufs: core: Introduce function ufshcd_query_attr_qword()

ozgun kultekin <ozgunkultekin@gmail.com>
    smb: client: do not let the server grow a write subrequest

Shyam Prasad N <sprasad@microsoft.com>
    cifs: make retry logic in read/write path consistent with other paths

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry and inode on unmount from late oplock break

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry on unmount from persistent handle reopen

Ruben Wauters <ruben.wauters@linux.dev>
    drm/gud: fix potential divide error due to optimisation

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: free the label of lines released after their chip was removed

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: wait for pending label frees before cleaning up desc_srcu

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: don't overwrite the entire flags field in gpiod_free_commit()

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: clear debounce period before the "requested" flag

Cooper Morgan <ext-github@cwooper.dev>
    drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Luca Ceresoli <luca.ceresoli@bootlin.com>
    drm/display: bridge-connector: attach the encoder to the created connector

Christoph Hellwig <hch@lst.de>
    direct-io: remove IOCB_NOWAIT support

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: consume TLS records without application data

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: move the TLS record read loop into a helper

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: use an aligned buffer for the TLS record type

Miguel Ojeda <ojeda@kernel.org>
    x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds

Gyeyoung Baek <gye976@gmail.com>
    accel/rocket: Fix drm_mm UAF on close vs in-flight job

Guangshuo Li <lgs201920130244@gmail.com>
    accel/rocket: put IOMMU domain on BO creation failure

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Add the AUX backlight minimum once on the custom curve

Carlos Bilbao <carlos.bilbao@kernel.org>
    scsi: target: iscsi: reject invalid size Extended CDB AHS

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

Abhiraj Dutta <abhirajdutta7@gmail.com>
    ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx

Abhiraj Dutta <abhirajdutta7@gmail.com>
    ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx

Parmjot Singh <parmjotsinghrobot@gmail.com>
    ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

Oleg Antonyan <oleg.b.antonyan@gmail.com>
    ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA

Akhil Arul <akhilarul324@gmail.com>
    ALSA: hda/tas2781-spi: Set tas_hda->dev in probe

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

Michael S. Tsirkin <mst@redhat.com>
    vhost: reject used ring batches larger than the ring

Michael S. Tsirkin <mst@redhat.com>
    Revert "vhost: split out-of-order used ring batches at every wrap"

Aamir Ahmed <elb12345@hotmail.co.uk>
    vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Xu Rao <raoxu@uniontech.com>
    vhost/net: Fix receive queue test in busy poll

Brajesh Gupta <brajesh.gupta@imgtec.com>
    drm/imagination: Set scheduler timeout period higher than Firmware timeout

Andrea Righi <arighi@nvidia.com>
    sched_ext: Enable tick for finite slices on nohz_full

Po-Hao Huang <phhuang@realtek.com>
    wifi: rtw89: modify active scan rule for 6GHz band

Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
    ASoC: SOF: Intel: lnl: Enable offload for UAOL link

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Flush exception route while replacing nexthop.

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.

David Hildenbrand (Arm) <david@kernel.org>
    mm/gup: limit pagecache folio refcount when grabbing references

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: flush pending references early before the folio limit

David Hildenbrand (Arm) <david@kernel.org>
    mm: limit pagecache folio refcount when splicing into pipes

David Hildenbrand (Arm) <david@kernel.org>
    mm: limit pagecache folio refcount when mapping pages

Zhan Xusheng <zhanxusheng1024@gmail.com>
    vdso/math64: Use OPTIMIZER_HIDE_VAR() in __iter_div_u64_rem()

Chris Mason <mason@kernel.org>
    futex: Fix private hash use-after-free on resize

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: say when we are busy, and leave the busy state on read

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: acknowledge delivered data before resetting a call

Bernard Pidoux <bernard.f6bvp@gmail.com>
    ax25: leave the busy state when the application reads

Bernard Pidoux <bernard.f6bvp@gmail.com>
    mkiss: leave the escaped state on any byte after FESC

Bernard Pidoux <bernard.f6bvp@gmail.com>
    netrom: leave the busy state when the application reads

Bernard Pidoux <bernard.f6bvp@gmail.com>
    netrom: bound the resequencing queue while we are busy

Bernard Pidoux <bernard.f6bvp@gmail.com>
    netrom: clear the choke flag on frames sent again

Samuel Holland <samuel@sholland.org>
    Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"

Vincent Donnefort <vdonnefort@google.com>
    tracing: Take trace_access_lock() in tracing_buffers_ioctl()

David Carlier <devnexen@gmail.com>
    tracing: Ignore .function on the function trace event

David Carlier <devnexen@gmail.com>
    tracing: Drop the synthetic event ref when clearing hist triggers

Steven Rostedt <rostedt@goodmis.org>
    tracing: Do not allow user events to add a system name

Jaewon Jung <jaewon8868@gmail.com>
    tracing: Avoid undefined shifts for zero histogram map size

Kyle Zeng <kylebot@openai.com>
    tracing/filters: Treat zero-length dynamic strings as empty

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix false success return in process_system_preds()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Check for missing operand after operator in parse_pred()

David Carlier <devnexen@gmail.com>
    tracing/user_events: Don't free an event that a dynamic event still references

Chaosheng Qu <chaosheng.qu.linux@gmail.com>
    tracing/osnoise: Don't start a kthread in timerlat user-space mode

koraynilay <koray.fra@gmail.com>
    smb: client: fix times assignments in cifs_posix_to_fattr()

koraynilay <koray.fra@gmail.com>
    smb: client: fix negative timestamps being read from smb

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: fail SMB2 responses with a bad signature

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert path_consumed to mount charset units

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails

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
    nvmet: zero the entire Get Log Page transfer buffer

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: use overflow-safe range checks in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: roll back queue bindings on connection failure

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: handle short reads and writes in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-tcp: only wait for in-capsule data for inline SGLs

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-fcloop: free the LS request when delivery fails

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-fc: reject duplicate queue IDs on Create Connection

Yaohan Li <shunsheng1218@gmail.com>
    nvme: stop asynchronous event work before ANA teardown

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: reject invalid reconnect_delay sysfs values

Yingjie Wang <1075151112@qq.com>
    nvme: avoid wrapping admin_timeout and io_timeout

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-tcp: require the R2T offset to match the data sent

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-loop: release the target request when SG setup fails

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-auth: use the parsed offset for the DH-CHAP key

Joas Antonio dos Santos <joasantonio108@gmail.com>
    net: usb: smsc75xx: reject frames without a full header and FCS

Zxyan Zhu <zxyan0222@gmail.com>
    net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: don't discard frames with only a checksum error

Arun Iyengar <aiyengar1990@gmail.com>
    net: stmmac: drop the rest of the frame when napi_build_skb() fails

Chris J Arges <carges@cloudflare.com>
    net: prevent receive header offset overflow during decapsulation

Eric Dumazet <edumazet@kernel.org>
    net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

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

Rik van Riel <riel@surriel.com>
    xfs: keep successful near rt allocations

Hengyu Liang <hengyul@cs.unc.edu>
    xfs: fix f_bfree underflow in statfs()

Daejun Park <daejun7.park@samsung.com>
    xfs: break layouts before swapping extents

Ding Feng <dingf3ng@gmail.com>
    zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    xarray: fix index jumping backwards in xas_find()

Adrian Schlegel <me@adrianschlegel.com>
    x86/mce: Do not treat cache hierarchy errors as memory errors

Richard Weinberger <richard@nod.at>
    x86/Kconfig: Enable ROX also when STRICT_KERNEL_RWX is present

WeitaoWang-oc <WeitaoWang-oc@zhaoxin.com>
    x86/apic/msi: Fix MSI interrupt affinity configuration

Antonio Borneo <antonio.borneo@foss.st.com>
    watchdog: stm32_iwdg: set driver data before requesting interrupt

Antonio Borneo <antonio.borneo@foss.st.com>
    watchdog: stm32_iwdg: serialize accesses to EWCR register

Zhao Feng <zhaofeng2@cmss.chinamobile.com>
    watchdog: npcm: fix sleeping clock call in restart handler

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix use-after-free of fs->tag on device removal

Michael S. Tsirkin <mst@redhat.com>
    vhost: split out-of-order used ring batches at every wrap

Matt Turner <mattst88@gmail.com>
    vgacon: Fall back to the dummy console if mapping VGA memory fails

Eric Dumazet <edumazet@kernel.org>
    udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket

Sebastian Reichel <sebastian.reichel@collabora.com>
    spi: Fix runtime PM imbalance on pump transfer message error

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: check MAP_SHARED_VALIDATE mappings as shared

Günther Noack <gnoack3000@gmail.com>
    selftests/landlock: Test that layering does not break refer

SJ Park <sj@kernel.org>
    selftests/damon/sysfs_memcg_path_leak: define ksft_skip

Eric Dumazet <edumazet@kernel.org>
    sctp: use skb_set_transport_header_careful() in sctp_v6_err()

Yves Bieri <yves.bieri@theori.io>
    sctp: do not free a new asoc peeled off while sendmsg slept

Cen Zhang <zzzccc427@gmail.com>
    ocfs2: serialize inode journal access with shutdown

Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
    ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

Cen Zhang <zzzccc427@gmail.com>
    ocfs2: advance locking_state through the live cursor

Cen Zhang <zzzccc427@gmail.com>
    ocfs2/dlmfs: keep the superblock alive during lock work

Miguel Ojeda <ojeda@kernel.org>
    objtool/rust: add more `noreturn` Rust functions for Rust 1.101.0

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

Peder Bergan <peder.bergan@gmail.com>
    rust: str: tie Formatter to its backing buffer

Marwan Mohamed Zein <marawanzein222@gmail.com>
    rust: iov: fix return lifetime of `copy_from_iter_raw()`

Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
    riscv: unaligned: fix __setup handlers

Guobin Zhang <guobin.zhang@intel.com>
    riscv: signal: protect regs->status RMW from concurrent preemption

Yunhui Cui <cuiyunhui@bytedance.com>
    riscv: Fix SR_SUM leakage across context switches

Bradley Morgan <brads@mainlining.org>
    powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Nathan Chancellor <nathan@kernel.org>
    powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()

Jiale Yao <yaojiale02@163.com>
    powerpc/eeh: NUL-terminate force recovery input

Paul Moses <p@1g4.org>
    perf record: Reject CPU indices equal to the mask size

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: widen the indirect RDMA context counters

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: reject zero-length buffer descriptors

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    RDMA/srpt: bound the indirect descriptor table to the IU

Deep Shah <deepshah146@gmail.com>
    RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Jaeyeong Lee <lee@jaeyeong.cc>
    RDMA/rtrs: Register client event handler after capability check

Moshe Shemesh <moshe@nvidia.com>
    RDMA/mlx5: Skip vport context query on FW without ib_virt support

Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
    RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G

Abhijit Gangurde <abhijit.gangurde@amd.com>
    RDMA/ionic: Use a linear QID space when udma_shift is zero

Nathan Chancellor <nathan@kernel.org>
    rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

Nathan Chancellor <nathan@kernel.org>
    qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()

Shrikanth Hegde <sshegde@linux.ibm.com>
    PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Muchun Song <muchun.song@linux.dev>
    mm: fix missing page-table destructor in pagetable_free()

David Hildenbrand (Arm) <david@kernel.org>
    mm/userfaultfd: fix PTE table overruns in UFFDIO_MOVE

David Hildenbrand (Arm) <david@kernel.org>
    mm/rmap: fix PTE table overruns during batched unmap

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_KERNEL_FILE_PAGES on cross-node migration

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_FILE_THPS on cross-node migration

Andrew Morton <akpm@linux-foundation.org>
    mm/mempolicy: use one node set for interleave weights

David Hildenbrand (Arm) <david@kernel.org>
    mm/memfd: handle GUP pins more reliably when write-sealing

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE

Kuniyuki Iwashima <kuniyu@google.com>
    mm/kasan/kunit: add double-free tests involving kfree_rcu_sheaf()

Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
    mm/filemap: stop fault-around when the walk steps back

Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
    mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test

Aveline Noir <jm5905938@gmail.com>
    mm/damon/core: reset watermark wait state on each iteration

Mani Tofigh <mt4022@columbia.edu>
    mm, swap: stop cluster list scans once swapoff clears SWP_WRITEOK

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

Gautam Menghani <gautam@linux.ibm.com>
    KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: validate cport in received sync records

Zihan Xi <zihanx@nebusec.ai>
    ipvs: reject FTP control ports as data ports

Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
    ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Eric Dumazet <edumazet@kernel.org>
    ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()

Eric Dumazet <edumazet@kernel.org>
    ipv6: gro: limit the number of extension headers

Jaeyeong Lee <lee@jaeyeong.cc>
    net/tls: serialize context removal in tls_device_down()

Nathan Chancellor <nathan@kernel.org>
    mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: fix rcu reader NULL dereference after the tree is emptied

Joas Antonio dos Santos <joasantonio108@gmail.com>
    mac802154: llsec: reject secured frames with security level 0

Alice Ryhl <aliceryhl@google.com>
    kbuild: rust: disable function merging unconditionally

Henry Martin <bsdhenrymartin@gmail.com>
    ip6mr: prevent info-leak in ip6mr_cache_report()

David Hildenbrand (Arm) <david@kernel.org>
    iommufd: fix cleanup when adding memfd folio pins fails

Juan Parrado <jparrado.1817@gmail.com>
    Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30

Juan Parrado <jparrado.1817@gmail.com>
    Input: xpad - add support to Hori Real Arcade Pro 4

Sergei Kuznetsov <kernel@phnx47.net>
    Input: xpad - add GameSir G7 Pro support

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

Rosen Penev <rosenp@gmail.com>
    hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take

Vítor Hugo Silva <vitorhg20080@gmail.com>
    hwmon: (ads7871) Add error handle from spi_setup()

Guenter Roeck <linux@roeck-us.net>
    hwmon: Use per-device lockdep keys

Xuanqiang Luo <luoxuanqiang@kylinos.cn>
    iavf: fix QoS capabilities memory leak

Xuanqiang Luo <luoxuanqiang@kylinos.cn>
    iavf: fix ASQ command buffer leak on init failure

Xuanqiang Luo <luoxuanqiang@kylinos.cn>
    iavf: add missing PTP adjustment callbacks

Sung Byeongchan <tjdqudcks0424@naver.com>
    ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Joas Antonio dos Santos <joasantonio108@gmail.com>
    hugetlbfs: move hugetlbfs_free_inode tracepoint to ->destroy_inode()

Amaan Cheval <amaan.cheval@gmail.com>
    gve: refuse XDP on queue formats without XDP support

Amaan Cheval <amaan.cheval@gmail.com>
    gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: don't overwrite the entire flags field in gpiod_get_direction()

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: keep the line state workqueue alive until device release

Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
    gpio: virtio: compute the line names size in a size_t

Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
    gpio: virtio: bound the line names block by its configured size

David Thompson <davthompson@nvidia.com>
    gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

Alexandre Becholey <alex@becholey.ch>
    gpio: ljca: Validate the pin index of interrupt events

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: cdev: don't overwrite the whole flags field when configuring lines

Junyoung Jang <graypanda.inzag@gmail.com>
    fuse: skip dcache instantiation for readdirplus names with embedded NUL

Miklos Szeredi <mszeredi@redhat.com>
    fuse: limit name size in listxattr

Miklos Szeredi <mszeredi@redhat.com>
    fuse: fix possible UAF in fuse_direntplus_link()

Hungyu Lin <dennylin0707@gmail.com>
    fuse: clear the old EOF tail before writeback-cache writes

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

Eric Biggers <ebiggers@kernel.org>
    fscrypt: Initialize ->ci_master_key before publication

Breno Leitao <leitao@debian.org>
    fgraph: Do not mark index 0 in every shadow stack frame

Vineet Gupta <vineet.gupta@linux.dev>
    fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Sang-Heon Jeon <ekffu200098@gmail.com>
    fault-inject: fix boot failure with fault injection boot parameters

Aristeu Rozanski <aris@redhat.com>
    EDAC/i5000: Fix slot number passed to determine_mtr()

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Serialize restricted DMA pool initialization

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Properly tear down the default pool on exit

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-coherent: serialize reserved memory pool initialization

Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
    cpufreq: Skip inactive policies in cpufreq_driver_target()

Sumit Gupta <sumitg@nvidia.com>
    cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Mickaël Salaün <mic@digikod.net>
    capabilities: Check PR_SET_SECUREBITS with ns_capable()

Jiri Olsa <jolsa@kernel.org>
    bpf: Restrict uprobe ctx writes to the registers ptrace can set

Xu Rao <raoxu@uniontech.com>
    Bluetooth: MGMT: Fix runtime config status opcode

Joas Antonio dos Santos <joasantonio108@gmail.com>
    Bluetooth: hci_qca: clear qca_memdump when discarding dump packets

Alex Kazinsky <a.kazinsky@ideco.ru>
    blk-iocost: Fix overflow in donation weight calculation

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT

Justinien Bouron <jbouron@amazon.com>
    ata: libata-core: Add max sector quirk to INTEL SSDSCKKB240G8

Chen Yuxi <chenyuxi19@huawei.com>
    ASoC: wm8962: Fix broken headset button caused by wrong guard constant

yzddMr6 <yzddmr6@gmail.com>
    ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks

Julius Bairaktaris <julius@bairaktaris.de>
    ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer

Julius Bairaktaris <julius@bairaktaris.de>
    ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: only disconnect the route a mixer control owns

Nicholas E. Andrade <sdnick484@gmail.com>
    ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

Ben Cressey <ben@cressey.dev>
    arm64: kexec: use a typed entry to fix kCFI oops

Ryan Roberts <ryan.roberts@arm.com>
    arm64: cpufeature: Remove Neoverse-V3/AE from the BBML3 allow list

Muchun Song <muchun.song@linux.dev>
    arm64/mm: fix destructor for unconstructed hotplug page tables

Vineet Gupta <vgupta@kernel.org>
    ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Christian Loehle <christian.loehle@arm.com>
    ACPI: CPPC: Reject EPP registers narrower than 8 bits

Ye Weihua <yeweihua4@huawei.com>
    ALSA: pcm: oss: Restore params flag after failed reconfiguration

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate the framebuffer selected for cursor updates

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate GB-only cursor command limits

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate command body sizes before parsing

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: return an error when a shared GB surface has no backup buffer

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: reserve dumb buffers while detaching their surfaces

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: reserve cursor MOBs before unpinning them

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log MOB limits outside the manager spinlock

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log missing primary planes only once

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: keep cursor mappings and pins with each plane state

Tomas M <tomas@slax.org>
    drm/vmwgfx: include legacy hotspots in GB-only cursor images

Vladimir Popov <popov.nkv@gmail.com>
    drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()

Jaeyeong Lee <finpiler@protonmail.com>
    drm/vmwgfx: Erase the detached resource entry on resource release

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: do not hand the embedded sg_table to the PRIME core

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: bound MKSSTAT lengths before rounding to pages

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: avoid underflow when stripping short GuestInfo replies

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Complete async page flips from an ordered workqueue

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Start shader code at varying offsets in its BO

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Fix off-by-one in the shader record BO handle check

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Drop BO usecnt before releasing the old FB

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Clear the slice caches before resetting a stalled GPU

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Check for a validated shader before reading its thread mode

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Hold a runtime PM reference while allocating the binner BO

Wentao Liang <vulab@iscas.ac.cn>
    drm/vc4: Fix firmware reference leak in vc4_hvs_bind()

Qiang Han <qiangh@amd.com>
    drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Apurv Mishra <Apurv.Mishra@amd.com>
    drm/amdkfd: Don't reuse a VRAM page that is still referenced

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: check CRIU SVM priv data bounds before allocating

David Francis <David.Francis@amd.com>
    drm/amdkfd: Acquire cwsr buffer during CRIU resume

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: only unregister the ATPX handler if we registered it

David Rosca <david.rosca@amd.com>
    drm/amdgpu: Fix VCE buffer size check for DPB and input surface

Erhan Bilgili <erhan.bilgili@gmail.com>
    drm/amdgpu: Fix UserQ slot availability checks

Andrei Krautsou <an9949an@gmail.com>
    drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Lijo Lazar <lijo.lazar@amd.com>
    drm/amdgpu: Allow cancelling a requested NPS mode

Jackie Liu <liuyun01@kylinos.cn>
    drm/amd/display: Fix logger leak on perf trace allocation failure

Wang Jiang <jiangwang@kylinos.cn>
    drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Joshua Horne <hornejd@etsu.edu>
    drm/amd/pm: send smu8 sclk level indices, not the level mask

Igor Paunovic <royalnet026@gmail.com>
    accel/rocket: number the cores by devicetree position, not bind order

Sanjay Yadav <sanjay.kumar.yadav@intel.com>
    drm/xe/query: Use ordered clock reads for engine cycles cpu_delta

Zongyao Bai <zongyao.bai@intel.com>
    drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled

Thomas Zimmermann <tzimmermann@suse.de>
    drm/vblank: timer: Do not block within critical section

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/radeon: only unregister the ATPX handler if we registered it

Andrey Misiurov <amisiurov@cloudlinux.com>
    drm/radeon: Bound GPIO I2C table entry count from VBIOS

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau: do not return early from a synchronous VM_BIND

Joe Finzel <joe@sudmix.de>
    drm/nouveau/gsp: only handle GSP interrupts routed to the host

Dave Airlie <airlied@redhat.com>
    drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)

Shigeaki Asai <y-asai.0816@docomonet.jp>
    drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Imre Deak <imre.deak@intel.com>
    drm/i915/ptl+: Add TypeC HPD pin selection for port B

Imre Deak <imre.deak@intel.com>
    drm/i915/pps: Reset PPS state after TypeC port init on resume

Imre Deak <imre.deak@intel.com>
    drm/i915/pps: Hold a TypeC link reference for PPS VDD

Imre Deak <imre.deak@intel.com>
    drm/i915/dp_aux: Take the TypeC port lock after the PPS lock

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/display: Flush the fbdev frontbuffer

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    drm/gud: avoid divide error in gud_stats_debugfs

Zizhi Wo <wozizhi@huawei.com>
    block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf, sockmap: Clear the redirect target after the stream parser runs

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf: Reject kernel threads in bpf_task_work_schedule()

Marco Giunta <marco_giunta@outlook.it>
    ASoC: aw88399: fix register used to disable I2S TX

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: validate ngpios before use

Sahaj Chaudhari <sahaj123.sc@gmail.com>
    gpio: davinci: use controller-specific MMIO for BINTEN

Peter Zijlstra <peterz@infradead.org>
    perf: Fix sigtrap vs fast-switch

Peter Zijlstra <peterz@infradead.org>
    perf: Fix sigtrap for software events

Tengda Wu <wutengda@huaweicloud.com>
    perf: Prevent duplicate sigtrap task work enqueue

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: tag_brcm: fix link-local detection with a prepended tag

Shravya KN <shravya.k-n@broadcom.com>
    tg3: Fix heap overflow in unbuffered NVRAM write path

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Skip management FW version when APE firmware is not ready

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported

Linus Torvalds <torvalds@linux-foundation.org>
    net: dpaa2-eth: fix objtool warning and logic bug

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Alexei Starovoitov <ast@kernel.org>
    bpf: Keep the MAC header in bpf_skb_change_tail()

Alexei Starovoitov <ast@kernel.org>
    bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()

Alexei Starovoitov <ast@kernel.org>
    bpf: Clear family and port of a short address for cgroup sockaddr hooks

Alexei Starovoitov <ast@kernel.org>
    bpf: Fail loads from a network header that was not set

Alexei Starovoitov <ast@kernel.org>
    bpf: Clear the data that bpf_msg_push_data() adds

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to read pinned maps with special fields

Alexei Starovoitov <ast@kernel.org>
    bpf: Zero bpf_list_head in copies of map values

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for dumps of xlated insns

Altgelt, Max (Nextron) <max.altgelt@nextron-systems.com>
    bpf: don't skip other information if xlated_prog_insns is skipped

Alexei Starovoitov <ast@kernel.org>
    bpf: Limit reads of variables of the kernel

Alexei Starovoitov <ast@kernel.org>
    bpf: Give syscall programs without CAP_PERFMON the base helpers only

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix reads past an enum in prints of BTF data

Alexei Starovoitov <ast@kernel.org>
    bpf: Refuse mmap() of a part of an arena

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the attach type when a cgroup link gets another program

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix NULL dereference in XDP redirect from async callbacks

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not fill jited line info for a hidden subprog

Alexei Starovoitov <ast@kernel.org>
    bpf: Add the symbol of a prog before its id

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not trust the neighbour of tp_btf/neigh_create

Alexei Starovoitov <ast@kernel.org>
    bpf: Keep the names in front of a number in delegate options

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not allow bpf_d_path() by an id of another BTF

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't clear saddr before ->put_port().

Eric Dumazet <edumazet@kernel.org>
    ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()

Aristo Chen <aristo.chen@canonical.com>
    net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Jan Schär <jan@jschaer.ch>
    gpiolib: fix inverted trace values in gpiod_get_array_value()

Alexei Starovoitov <ast@kernel.org>
    bpf: Save irq flags on the stack when freeing a list head or rb root

Kaitao Cheng <chengkaitao@kylinos.cn>
    bpf: clear list node owner and unlink before drop

Alexei Starovoitov <ast@kernel.org>
    bpf: net_sched: Defer bpf_kfree_skb() to irq_work with irqs off

Antonio Quartulli <antonio@mandelbit.com>
    tun: bound the NAPI receive queue

Jiayuan Chen <jiayuan.chen@linux.dev>
    ipv4: fix conntrack defrag forwarding after ip_frag_reinit()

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

Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
    net: bcmasp: avoid refcount drain on probe

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror destination and source state tracking

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: use the correct override register 2 Gbps bit

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: clear stale state when creating an ARL entry

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix the SRAB grant timeout check

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: initialize the jumbo frame size register offset

Jakub Kicinski <kuba@kernel.org>
    eth: bnxt_en: restore Tx coalescing after re-allocating the completion ring

Jakub Kicinski <kuba@kernel.org>
    eth: bnxt_en: restore Rx coalescing after re-allocating the completion ring

Saurabh Sengar <ssengar@linux.microsoft.com>
    workqueue: Skip redundant unbound updates during CPU bringup

Marco Giunta <marco_giunta@outlook.it>
    ASoC: aw88166: fix backup restoring the RE value instead of saving it

Andrea Parri <parri.andrea@gmail.com>
    ftrace: Fix lost recursion records in ftrace_record_recursion()

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains

Rodrigo Vivi <rodrigo.vivi@intel.com>
    drm/xe/hwmon: Unregister hwmon before the device is unplugged

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Ard Biesheuvel <ardb@kernel.org>
    efi/tpm: Allocate the event log from EFI loader data again

Ard Biesheuvel <ardb@kernel.org>
    x86/efi: Disregard the INITRD and MEMATTR config tables after kexec

Karl Mehltretter <kmehltretter@gmail.com>
    cgroup/rstat: disable preemption in css_rstat_updated()

Shihuang Liu <shlomojune6@gmail.com>
    net: sock_reuseport: Check program type on the migration path

Alexei Starovoitov <ast@kernel.org>
    bpf: Let the bpf_fastcall boundary cover the longest pattern

Christian Göttsche <cgzones@googlemail.com>
    jbd2: set JBD2_LOADED under j_state_lock

Filipe Manana <fdmanana@suse.com>
    btrfs: fix delayed inode count leak after failure to delete inode ref

Filipe Manana <fdmanana@suse.com>
    btrfs: fix incorrect task accounting on error during io_uring read

Caleb Sander Mateos <csander@purestorage.com>
    io_uring/uring_cmd: avoid double indirect call in task work dispatch

Filipe Manana <fdmanana@suse.com>
    btrfs: fix blocking allocation for nowait encoded reads of inline extents

Filipe Manana <fdmanana@suse.com>
    btrfs: abort transaction on failure to update inode after hole punching

Filipe Manana <fdmanana@suse.com>
    btrfs: fix double release of space when cloning compressed inline extent

Filipe Manana <fdmanana@suse.com>
    btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()

Arnav Kapoor <kapoorarnav43@gmail.com>
    ASoC: SOF: control: reject out-of-range enum values

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: fix UAF due to race between putting workspace and reclaim

Filipe Manana <fdmanana@suse.com>
    btrfs: fix race between concurrent sync direct IO writes

Boris Burkov <boris@bur.io>
    btrfs: downgrade the reflink source inode lock for tree walking

Boris Burkov <boris@bur.io>
    btrfs: pre-flush reflink source before taking inode locks

Cheng Yongkang <teel4res@gmail.com>
    btrfs: remove devid kobject when deleting a missing device

Hugo Sales <hugo@hsal.es>
    cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: intel_pstate: Use mutex guard for driver locking

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_m2m: allow only one task at a time per stream

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_m2m: fix out-of-bounds write when draining the output FIFO

Binbin Deng <18983559317@163.com>
    btrfs: wait for a grace period before freeing a new device

Filipe Manana <fdmanana@suse.com>
    btrfs: send: fix invalid access to inline extents in clone_range()

Filipe Manana <fdmanana@suse.com>
    btrfs: send: fix missing hole punching during incremental send

Eric Dumazet <edumazet@kernel.org>
    tun: flush uc and mc addresses in TUNSETLINK

Randy Dunlap <rdunlap@infradead.org>
    chardev: GPIO common access methods: repair non-kernel-doc comment

Anastasia Eskova <anastasia.eskova@ibm.com>
    s390/cert_store: Only allow the kernel to create cert_store_key keys

Anastasia Eskova <anastasia.eskova@ibm.com>
    s390/cert_store: Allocate keyring with link restriction

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio: Return success after monitoring requested events

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio: Preserve device listing errors in lsgpio

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools: gpio-hammer: Accept the maximum number of line offsets

Antonio Quartulli <antonio@mandelbit.com>
    tun: complete the zerocopy buffer of packets consumed by XDP

Yifan Feng <evanfengff@gmail.com>
    tracing/fprobe: Do not let KASAN check the $stackN read

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Use the registered global tracing parameter names

Kai Vehmanen <kai.vehmanen@linux.intel.com>
    ALSA: hda: intel: Release i915 power also when delayed probe fails

Petr Oros <poros@redhat.com>
    ice: allow reading the last byte of the NVM and Shadow RAM regions

Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
    ice: use global queue index in TC to-queue offload

Uri Dar <udar@nvidia.com>
    net/mlx5: E-Switch, skip vport change work for disabled vports

Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
    net: do not run out of frags in alloc_skb_with_frags()

Han Gao <gaohan@iscas.ac.cn>
    riscv: efi: Map runtime MMIO with device attributes

Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
    net: qrtr: ns: keep notifying local servers after a failed send

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: skip disabled Tx rings when setting the queue NAPI

Yevgeny Kliteynik <kliteyn@nvidia.com>
    net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Yevgeny Kliteynik <kliteyn@nvidia.com>
    net/mlx5: HWS, Handle NULL in vport destination action creation

Eric Dumazet <edumazet@kernel.org>
    net: clear skb->mac_len in skb_unset_mac_header()

Gal Pressman <gal@nvidia.com>
    net/mlx5e: Release FIB event work flows before dropping RTNL

Imre Kaloz <kaloz@kernel.org>
    net: marvell: prestera: disable port before changing its MAC mode

Jiayuan Chen <jiayuan.chen@linux.dev>
    ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: avoid waiting for TPACKET_V3 copies at retirement

chris@kode54.net <chris@kode54.net>
    ALSA: usb-audio: Ignore trailing whitespace in quirk_flags

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()

Kiran K <kiran.k@intel.com>
    Bluetooth: btintel_pcie: Set only MAC_INIT in btintel_pcie_mac_init()

Thomas de Gruijter <thomasdegruijter@pm.me>
    Bluetooth: MSFT: Only enable the advertisement filter with monitors

Thomas de Gruijter <thomasdegruijter@pm.me>
    Bluetooth: MSFT: Record the filter state on Command Disallowed

Jiale Yao <yaojiale02@163.com>
    usb: cdns3: report endpoint reset timeout

Sang-Hoon Choi <csh0052@gmail.com>
    HID: nintendo: release the player ID when LED setup fails

Mathias Krause <minipli@grsecurity.net>
    HID: Intel-thc-hid: Fix REGMAP dependency

Tim Zimmermann <tim@linux4.de>
    hid: intel-thc-hid: Select SGL_ALLOC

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

Shunbo Shi <shishunbo@cmss.chinamobile.com>
    usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails

Shunbo Shi <shishunbo@cmss.chinamobile.com>
    usb: gadget: f_hid: fix race between userspace report update and GET_REPORT response

Shunbo Shi <shishunbo@cmss.chinamobile.com>
    usb: gadget: f_hid: fix report_list entries leak

Koichiro Den <den@valinux.co.jp>
    dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Zhang Shurong <zhang_shurong@foxmail.com>
    dmaengine: rcar-dmac: Fix PM usage counter imbalance

SeungUk Nam <tmddnr49449@gmail.com>
    dmaengine: idxd: Free the minor number when cdev setup fails

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend

Thaison Phan <thaisonphan@google.com>
    tcp: accecn: initialize AccECN fields in syncookie path

Thaison Phan <thaisonphan@google.com>
    tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Terrence Adams <tadamsjr@google.com>
    scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: order the TX ring index accesses

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: publish the buffer address before OWN

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: unmap RX buffers on stop with their mapped size

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: unmap the buffer of a dropped RX frame

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: release the TX ring on stop

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: drop a TX frame whose DMA mapping failed

Kordian Chmielewski <kudzo51@gmail.com>
    net: bcm4908_enet: fix the TX ring wrap

Artemii Mashanov <ralerrdirsardx@gmail.com>
    cxgb4: allocate the full ethtool filter location array

Alexander Duyck <alexanderduyck@fb.com>
    fbnic: Wait for in-flight PTP timestamps before treating Tx as idle

Tianyi Gao <tianyi@cloudflare.com>
    xsk: reject TX checksum requests that overflow skb->csum_start

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Disable sensor before hub close on removal

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor: custom: Set owner for misc device

Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
    HID: sensor-hub: Synchronize callback removal with raw events

Myeonghun Pak <mhun512@gmail.com>
    HID: magicmouse: disable the multitouch work on removal

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MSFT: Free the response of the monitor commands

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MSFT: Protect the event prefix with hdev->lock

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: mgmt: Fix mesh transmission locking and lifetime

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: mgmt: Reject zero multi advertising rotation duration

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Initialize ism array in query_diag320_subcodes()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Validate hash length in check_certificate_valid()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Do not search the process keyrings for the cert_store keyring

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix error handling of get_user_session_keyring()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Don't create the BR/EDR channel while unregistered

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Check smp_data before using SMP_DEV()

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Serialize link key updates from smp_notify_keys()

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

Changyul Lee <lcy8047@gmail.com>
    scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Kyle Mahlkuch <kmahlkuc@linux.ibm.com>
    scsi: lpfc: Fix race conditions in ELS retry handling

Miri Korenblit <miriam.rachel.korenblit@intel.com>
    wifi: iwlwifi: mvm: correctly check the API version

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

Bart Van Assche <bvanassche@acm.org>
    drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()

Rob Clark <robin.clark@oss.qualcomm.com>
    drm/msm/gem: Clear nr_ops in lookup_ops() failure path

Rob Clark <robin.clark@oss.qualcomm.com>
    drm/msm/gem: Decrement loop idx if handle lookup fails

Rob Clark <robin.clark@oss.qualcomm.com>
    drm/msm/gem: Disallow nr_bos for VM_BIND contexts

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/msm: Remove abuse of drm_exec internals

Rob Clark <robin.clark@oss.qualcomm.com>
    drm/msm/gem: Fix VM_BIND range check

Hung-Chun Tseng <alan.tseng.cs@gmail.com>
    reset: spacemit: Fix the RCPU2 PWM reset registers

Colton Lewis <coltonlewis@google.com>
    irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs

Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
    reset: scmi: Set the device for the reset controller

Fuad Tabba <fuad.tabba@linux.dev>
    irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure

Fuad Tabba <fuad.tabba@linux.dev>
    irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them

Selby Mashiki <mashikiselby@gmail.com>
    memory: tegra: fix device_node leak in tegra186_mc_probe_device()

Myeonghun Pak <mhun512@gmail.com>
    memory: tegra: Shut down Tegra210 EMC timers before teardown

Oleg Keri <okerixx@gmail.com>
    soundwire: qcom: disable the interrupt before gating the clock

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Free mailbox state on mapping failure

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Unregister notifier on enable failure

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: imx: Validate MISC control response size

Zhengping Jiang <jiangzp@google.com>
    HID: vivaldi: avoid redundant feature report reads per usage

Shashikirana H K <shashikiranah@chromium.org>
    HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Julian Braha <julianbraha@gmail.com>
    irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Julian Braha <julianbraha@gmail.com>
    firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n

David Cemin <dcemin@nvidia.com>
    firmware: arm_ffa: Compare notify_id when looking up notifier callbacks

Geert Uytterhoeven <geert+renesas@glider.be>
    firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Mario Limonciello <mario.limonciello@amd.com>
    tpm: Call cmd_ready/go_idle for each command transmission

Jeff Johnson <jeff.johnson@oss.qualcomm.com>
    Revert "wifi: ath10k: Stop unanswered temperature reads"

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: do not compute period estimation when updating odr

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: fix estimated value larger than interrupt timestamp

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: prevent timestamps going back in time in transitions

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: improve period measurement by using a longer delay

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: better timestamp alignment when using watermark

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: convert to kernel types

Shi Hao <i.shihao.999@gmail.com>
    iio: common: fix spelling mistakes in comments

Jocelyn Falempe <jfalempe@redhat.com>
    drm/ast: Handle framebuffer from dma-buf

Julian Anastasov <ja@ssi.bg>
    ipvs: honor the overload state and do not enter it forever

Julian Anastasov <ja@ssi.bg>
    ipvs: read flags and seqs in master atomically

Myeonghun Pak <mhun512@gmail.com>
    iio: proximity: hx9023s: Allocate trigger before requesting IRQ

Pan Chuang <panchuang@vivo.com>
    iio: proximity: Remove redundant dev_err()/dev_err_probe()

Christopher Hoover <ch@murgatroid.com>
    iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: unwind ZynqMP platform init on probe failure and remove

Josef Bacik <josef@toxicpanda.com>
    w1: w1_therm: lock the list of slaves for the bulk read

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths

Sean Anderson <sean.anderson@linux.dev>
    usb: dwc3: Always deassert xilinx resets

Ihor Urazov <z0rc3r@gmail.com>
    usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't fail writeback preparation if the task is dying

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't write back through O_DIRECT handles

Joseph Qi <joseph.qi@linux.alibaba.com>
    smb: client: hold server ref while queueing reconnect work

Daejun Park <daejun7.park@samsung.com>
    ovl: bump the impure dir version when linking a file with origin

Giuseppe Scrivano <giuseppe@scrivano.org>
    ovl: follow lower to lowerdata redirects from any lower layer

Amir Goldstein <amir73il@gmail.com>
    ovl: do not check the deferred lowerdata redirect on index lookup

Amir Goldstein <amir73il@gmail.com>
    ovl: fix leak of lowerdata redirect on ovl_get_inode() failure

Amir Goldstein <amir73il@gmail.com>
    ovl: do not read the flags of a put upper dentry in lookup

Christian Brauner <brauner@kernel.org>
    ovl: refactor ovl_lookup()

Takashi Iwai <tiwai@suse.de>
    Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: PM: Avoid initializing power management for absent devices

Christopher Hoover <ch@murgatroid.com>
    iio: temperature: hid-sensor-temperature: Use per-instance callbacks

Josef Bacik <josef@toxicpanda.com>
    iio: adc: ad7923: add the AD7927 to the SPI ID table

Ming-Hung Tsai <mtsai@redhat.com>
    dm: fix use-after-free when dm_get_device() widens the open mode

Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
    dm cache: validate the discard block size before narrowing

Sasha Levin <sashal@kernel.org>
    Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"

Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
    Bluetooth: l2cap: defer conn param update to avoid conn->lock/hdev->lock inversion

Tejun Heo <tj@kernel.org>
    sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Check hardware status on timeout

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Refactor error handling into helper functions

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Vlastimil Babka (SUSE) <vbabka@kernel.org>
    mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Brendan Jackman <jackmanb@google.com>
    mm: rejig pageblock mask definitions

Josef Bacik <josef@toxicpanda.com>
    mm: page_isolation: do not take slab pages for free

David Hildenbrand (Arm) <david@kernel.org>
    mm/memory_hotplug: fix possible race in scan_movable_pages()

Kefeng Wang <wangkefeng.wang@huawei.com>
    mm: page_isolation: introduce page_is_unmovable()

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt

Gregory Price <gourry@gourry.net>
    page_alloc: allow migration of smaller hugepages during contig_alloc

Gregory Price (Meta) <gourry@gourry.net>
    mm/hugetlb: retry the pool walk when the zonelist is rebuilt

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry allocations that raced with a zonelist rebuild

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Fix updates of cached resolved frequency and index

Wentao Liang <vulab@iscas.ac.cn>
    gpio: keep the chip reference when deferred setup fails

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: name regmaps to fix debugfs collisions

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211_hwsim: ignore non-generic netlink releases

Ian Bridges <icb@fastmail.org>
    ksmbd: skip metadata-only opens in sharing checks

Seiji Nishikawa <snishika@redhat.com>
    sched/core: Do not touch SMT siblings that have not joined the core yet

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Fix typo 'immediatly' -> 'immediately'

Anton Lundin <glance@ac2.se>
    hwmon: (nct6775) Handle dual use registers

Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
    watchdog: rzv2h: Drop runtime PM handling from WDTDCR init

Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
    watchdog: rzv2h: Use pm_runtime_put_sync()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    watchdog: rz: Discard pm_runtime_put() return values

Tim Menninger <tmenninger@everpuredata.com>
    pNFS: avoid repeatedly cancelling I/O for the same lseg

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Force passing target frequency to driver during resume

Viresh Kumar <viresh.kumar@linaro.org>
    cpufreq: Avoid redundant target() calls for unchanged limits

Uladzislau Zhauniarovich <uladzislau.zhauniarovich@gmail.com>
    arm64: suspend: Only track cpuidle context for idle tasks

Ada Couprie Diaz <ada.coupriediaz@arm.com>
    arm64: suspend: rely on daif helpers to handle PMR

Waiman Long <longman@redhat.com>
    cgroup/cpuset: Correctly set isolated_cpus when switching partition state

Yingjie Wang <x-professor@outlook.com>
    tcp: free saved_syn after an RCU grace period

Eric Dumazet <edumazet@google.com>
    tcp: move __reqsk_free() out of line

Cheng Yongkang <teel4res@gmail.com>
    btrfs: reject refs=0 subvolume without DEAD in SUBVOL_SYNC_WAIT

Yuansheng Yang <0xbeac@gmail.com>
    KEYS: Protect pkey method checks against type removal

Mohammed EL Kadiri <med08elkadiri@gmail.com>
    keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Expand key->{datalen,quotalen} to unsigned int

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Switch ftrace ops when adding probe with post_handler

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: proximity: sx9360: fix sampling frequency write and available range

Kuba Piecuch <jpiecuch@google.com>
    sched_ext: Read exit_kind before flushing in scx_flush_disable_work()

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove IPV6_ADDRFORM.

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Close only opened braces in compact output

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    Bluetooth: btusb: fix use-after-free in force_poll_sync

Longxuan Yu <ylong030@ucr.edu>
    8021q: delete cleared egress QoS mappings

Longxuan Yu <ylong030@ucr.edu>
    8021q: use RCU for egress QoS mappings

Alice Ryhl <aliceryhl@google.com>
    rust_binder: push BR_TRANSACTION_COMPLETE before BR_FAILED_REPLY

Ian Abbott <abbotti@mev.co.uk>
    comedi: comedi_bond: Fix leak of opened device references

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write

Wahid Khan <wahidzk0091@gmail.com>
    ksmbd: refuse to read a handle that is not open for reading

Jiwoo Kim <arpe1618@gmail.com>
    ksmbd: pin parent dentries in SMB2 CREATE ACL path

Eric Dumazet <edumazet@kernel.org>
    net: wait for in-flight device unregistrations before netns dismantle

Pin-yen Lin <treapking@google.com>
    gve: Block invalid ring sizes when device options are 0

Pin-yen Lin <treapking@google.com>
    gve: Fix race between stats query and queue reconfig

Tim Menninger <tmenninger@everpuredata.com>
    xprtrdma: serialize unmap_sync with xprt_disconnect

JP Kobryn <jp.kobryn@linux.dev>
    mm/page_alloc: use existing highatomic reserves on the buddy fastpath

Frank van der Linden <fvdl@google.com>
    mm/page_alloc: don't increase highatomic reserve after pcp alloc

Gregory Price (Meta) <gourry@gourry.net>
    mm/mmzone: read each zoneref slot once when filtering by nodemask

Leon Hwang <leon.hwang@linux.dev>
    bpf: Disallow interpreter fallback for BPF_ADDR_PERCPU insn

Leon Hwang <leon.hwang@linux.dev>
    bpf: Disallow interpreter fallback for arena-related insns

Tiezhu Yang <yangtiezhu@loongson.cn>
    bpf: Reject programs with inlined helpers if JIT is not available

Tiezhu Yang <yangtiezhu@loongson.cn>
    bpf: Introduce jit_required flag and remove bpf_prog_has_kfunc_call()

Jan Kara <jack@suse.cz>
    ext4: fix transaction overflow during writeback

Jan Kara <jack@suse.cz>
    ext4: teach ext4_meta_trans_blocks() about number of allocated extents

Eric Dumazet <edumazet@google.com>
    net: flush skb_defer_nodes in dev_cpu_dead()

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: codel: bound the dropping loop per dequeue call

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    sctp: validate cookie AUTH state before use

Alexei Starovoitov <ast@kernel.org>
    net: reject a negative TCP header offset in qdisc_pkt_len_segs_init()

Eric Dumazet <edumazet@kernel.org>
    net: harden qdisc_pkt_len_segs_init() against malicious GSO packets

Cosmin Ratiu <cratiu@nvidia.com>
    xfrm: Don't clobber inner headers when already set

Eric Dumazet <edumazet@google.com>
    net: pull headers in qdisc_pkt_len_segs_init()

Eric Dumazet <edumazet@google.com>
    net: init shinfo->gso_segs from qdisc_pkt_len_init()

Eric Dumazet <edumazet@google.com>
    netlink: do not free nlk->groups while lockless readers can use it

Sabrina Dubroca <sd@queasysnail.net>
    mpls: add seqcount to protect the platform_label{,s} pair

Chen-Yu Tsai <wenst@chromium.org>
    drm/gem-dma: Support dedicated DMA device for allocation and mapping


-------------

Diffstat:

 Documentation/arch/arm64/silicon-errata.rst        |   4 +
 Documentation/filesystems/overlayfs.rst            |  24 +-
 Documentation/trace/boottime-trace.rst             |   8 +-
 Makefile                                           |   8 +-
 arch/arc/include/asm/io.h                          |  13 +-
 arch/arm64/boot/dts/st/stm32mp231.dtsi             |  16 +-
 arch/arm64/boot/dts/st/stm32mp233.dtsi             |   1 +
 arch/arm64/boot/dts/st/stm32mp251.dtsi             |  14 +
 arch/arm64/boot/dts/st/stm32mp253.dtsi             |   1 +
 arch/arm64/include/asm/kexec.h                     |   2 +
 arch/arm64/kernel/cpufeature.c                     |   2 -
 arch/arm64/kernel/machine_kexec.c                  |   7 +-
 arch/arm64/kernel/probes/uprobes.c                 |   6 +
 arch/arm64/kernel/relocate_kernel.S                |  11 +-
 arch/arm64/kernel/suspend.c                        |  23 +-
 arch/arm64/kernel/vmlinux.lds.S                    |   5 +-
 arch/arm64/mm/mmu.c                                |   3 +-
 arch/parisc/kernel/entry.S                         |   4 -
 arch/parisc/kernel/ftrace.c                        |   2 +-
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/powerpc/include/asm/hw_irq.h                  |   2 +-
 arch/powerpc/kernel/eeh.c                          |   6 +-
 arch/powerpc/kernel/module_32.c                    |   3 +
 arch/powerpc/kvm/book3s_64_mmu_hv.c                |  33 +-
 arch/powerpc/kvm/book3s_hv.c                       |   4 +-
 arch/powerpc/kvm/book3s_hv_nested.c                |  34 +-
 arch/powerpc/kvm/book3s_xive.c                     |   5 +-
 arch/powerpc/xmon/xmon.c                           |   3 +-
 arch/riscv/include/asm/pgalloc.h                   |  14 +-
 arch/riscv/include/asm/pgtable-32.h                |   4 +-
 arch/riscv/include/asm/pgtable-64.h                |  50 +--
 arch/riscv/include/asm/pgtable.h                   |   4 +-
 arch/riscv/include/asm/switch_to.h                 |  30 +-
 arch/riscv/include/asm/vector.h                    |   2 +
 arch/riscv/include/asm/vmalloc.h                   |   5 +-
 arch/riscv/kernel/cpu.c                            |   4 +-
 arch/riscv/kernel/efi.c                            |   2 +-
 arch/riscv/kernel/entry.S                          |   6 +-
 arch/riscv/kernel/kernel_mode_fpu.c                |   4 +-
 arch/riscv/kernel/probes/uprobes.c                 |   6 +
 arch/riscv/kernel/signal.c                         |   2 +
 arch/riscv/kernel/unaligned_access_speed.c         |   4 +-
 arch/riscv/mm/init.c                               | 105 +++---
 arch/riscv/mm/kasan_init.c                         |  20 +-
 arch/riscv/mm/pgtable.c                            |   4 +-
 arch/riscv/mm/ptdump.c                             |   4 +-
 arch/s390/appldata/appldata_base.c                 |  12 +-
 arch/s390/kernel/cert_store.c                      | 108 ++++---
 arch/x86/Kconfig                                   |   2 +-
 arch/x86/Makefile                                  |   1 +
 arch/x86/kernel/apic/msi.c                         |   2 +-
 arch/x86/kernel/cpu/mce/core.c                     |  18 +-
 arch/x86/kernel/uprobes.c                          |  15 +
 arch/x86/platform/efi/efi.c                        |  34 ++
 arch/x86/platform/efi/quirks.c                     |   4 -
 block/blk-iocost.c                                 |   3 +-
 block/ioctl.c                                      |  19 +-
 drivers/accel/rocket/rocket_core.h                 |   4 +
 drivers/accel/rocket/rocket_drv.c                  |  96 +++---
 drivers/accel/rocket/rocket_drv.h                  |  13 +-
 drivers/accel/rocket/rocket_gem.c                  |  33 +-
 drivers/accel/rocket/rocket_gem.h                  |   4 +-
 drivers/accel/rocket/rocket_job.c                  |   6 +-
 drivers/accel/rocket/rocket_job.h                  |   2 +-
 drivers/acpi/cppc_acpi.c                           |   9 +
 drivers/acpi/device_pm.c                           |  23 +-
 drivers/acpi/glue.c                                |   8 +-
 drivers/android/binder/error.rs                    |   1 -
 drivers/android/binder/thread.rs                   |  44 ++-
 drivers/ata/libata-core.c                          |   3 +
 drivers/ata/libata-scsi.c                          |   2 +-
 drivers/block/ublk_drv.c                           |  22 +-
 drivers/bluetooth/btintel_pcie.c                   |  11 +-
 drivers/bluetooth/btusb.c                          |  10 +-
 drivers/bluetooth/hci_qca.c                        |   1 +
 drivers/char/tpm/tpm-chip.c                        |  24 --
 drivers/char/tpm/tpm-interface.c                   |  22 ++
 drivers/comedi/drivers/comedi_bond.c               |  24 +-
 drivers/cpufreq/cppc_cpufreq.c                     |  14 +-
 drivers/cpufreq/cpufreq.c                          |  81 +++--
 drivers/cpufreq/intel_pstate.c                     | 151 +++++----
 drivers/dma/idxd/cdev.c                            |   1 +
 drivers/dma/sh/rcar-dmac.c                         |   4 +-
 drivers/dma/stm32/stm32-mdma.c                     |   1 +
 drivers/edac/i5000_edac.c                          |   4 +-
 drivers/firmware/arm_ffa/driver.c                  |  11 +-
 drivers/firmware/arm_scmi/notify.c                 |   4 +-
 drivers/firmware/arm_scmi/transports/Kconfig       |   2 +-
 drivers/firmware/arm_scmi/transports/mailbox.c     |   7 +-
 .../firmware/arm_scmi/vendors/imx/imx-sm-misc.c    |  16 +-
 drivers/firmware/efi/libstub/tpm.c                 |   2 +-
 drivers/gpio/gpio-davinci.c                        |   4 +-
 drivers/gpio/gpio-ljca.c                           |  11 +-
 drivers/gpio/gpio-mlxbf2.c                         |  29 +-
 drivers/gpio/gpio-mvebu.c                          |  24 +-
 drivers/gpio/gpio-virtio.c                         |  13 +-
 drivers/gpio/gpiolib-cdev.c                        |  95 +++---
 drivers/gpio/gpiolib.c                             |  64 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c   |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |  52 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h            |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c            |  33 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |   7 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c              |  13 +
 drivers/gpu/drm/amd/amdgpu/soc21.c                 |   3 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  20 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   5 +
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  32 ++
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  65 ++--
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  34 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |   2 +
 .../drm/amd/display/modules/freesync/freesync.c    |  12 +-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    |  14 +-
 drivers/gpu/drm/ast/ast_mode.c                     |  11 +-
 drivers/gpu/drm/display/drm_bridge_connector.c     |  11 +-
 drivers/gpu/drm/drm_gem_dma_helper.c               |  21 +-
 drivers/gpu/drm/drm_syncobj.c                      |  45 ++-
 drivers/gpu/drm/drm_vblank.c                       |  34 +-
 drivers/gpu/drm/gud/gud_drv.c                      |  13 +-
 drivers/gpu/drm/i915/display/intel_ddi.c           |  10 +-
 drivers/gpu/drm/i915/display/intel_display.c       |  32 +-
 drivers/gpu/drm/i915/display/intel_display.h       |   1 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c        |  39 ++-
 drivers/gpu/drm/i915/display/intel_dsb.c           |  16 +-
 drivers/gpu/drm/i915/display/intel_fbdev.c         |  13 +-
 drivers/gpu/drm/i915/display/intel_pps.c           |  14 +
 drivers/gpu/drm/i915/display/intel_psr.c           |  34 +-
 drivers/gpu/drm/i915/display/intel_tc.c            |   9 +-
 drivers/gpu/drm/i915/i915_vma.c                    |   2 +-
 drivers/gpu/drm/i915/i915_vma_types.h              |   3 +
 drivers/gpu/drm/imagination/pvr_queue.c            |   3 +-
 drivers/gpu/drm/meson/meson_encoder_dsi.c          |   2 +-
 drivers/gpu/drm/msm/msm_drv.c                      |   3 +-
 drivers/gpu/drm/msm/msm_gem.h                      |   1 +
 drivers/gpu/drm/msm/msm_gem_submit.c               |   9 +-
 drivers/gpu/drm/msm/msm_gem_vma.c                  |  11 +-
 .../gpu/drm/nouveau/include/nvkm/engine/falcon.h   |   1 +
 drivers/gpu/drm/nouveau/nouveau_display.c          |  11 +-
 drivers/gpu/drm/nouveau/nouveau_sched.c            |   6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c    |   1 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c  |   4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c    |   1 +
 drivers/gpu/drm/radeon/radeon_atombios.c           |  22 +-
 drivers/gpu/drm/radeon/radeon_atpx_handler.c       |  13 +-
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     |   2 +-
 drivers/gpu/drm/scheduler/sched_entity.c           |  17 +-
 drivers/gpu/drm/vc4/vc4_bo.c                       |  43 ++-
 drivers/gpu/drm/vc4/vc4_crtc.c                     | 136 ++++----
 drivers/gpu/drm/vc4/vc4_drv.h                      |  21 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |  20 +-
 drivers/gpu/drm/vc4/vc4_hvs.c                      |  18 +-
 drivers/gpu/drm/vc4/vc4_irq.c                      |  37 ++-
 drivers/gpu/drm/vc4/vc4_v3d.c                      |   7 +-
 drivers/gpu/drm/vc4/vc4_validate.c                 |  15 +-
 drivers/gpu/drm/vc4/vc4_validate_shaders.c         |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_bo.c                 |   3 +
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c       | 166 +++++++---
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.h       |   4 +
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            | 208 ++++++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |  11 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c      |  55 ++--
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   6 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                |  21 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c           |   1 +
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c             |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c       |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c            |  28 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h         |  13 +-
 drivers/gpu/drm/xe/xe_bo.c                         |   7 +-
 drivers/gpu/drm/xe/xe_device.c                     |  32 +-
 drivers/gpu/drm/xe/xe_device.h                     |   1 +
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  30 +-
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c              |  14 +-
 drivers/gpu/drm/xe/xe_hwmon.c                      |  22 +-
 drivers/gpu/drm/xe/xe_hwmon.h                      |   2 +
 drivers/gpu/drm/xe/xe_query.c                      |   6 +-
 drivers/gpu/drm/xe/xe_shrinker.c                   |  81 +++--
 drivers/gpu/drm/xe/xe_sync.c                       |  33 +-
 drivers/hid/hid-letsketch.c                        |  21 +-
 drivers/hid/hid-magicmouse.c                       |   2 +-
 drivers/hid/hid-nintendo.c                         |   2 +-
 drivers/hid/hid-sensor-custom.c                    | 125 +++++---
 drivers/hid/hid-sensor-hub.c                       |  27 +-
 drivers/hid/hid-vivaldi-common.c                   |  91 +++---
 drivers/hid/intel-thc-hid/Kconfig                  |   2 +
 drivers/hwmon/ads7871.c                            |   4 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   9 +
 drivers/hwmon/hwmon.c                              |   7 +-
 drivers/hwmon/nct6775-core.c                       |  22 +-
 drivers/hwmon/sht3x.c                              |   4 +-
 drivers/hwmon/w83791d.c                            |   4 +-
 drivers/hwmon/w83792d.c                            |   4 +-
 drivers/iio/adc/ad7923.c                           |   1 +
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |   2 +-
 .../iio/common/hid-sensors/hid-sensor-attributes.c |   2 +-
 .../iio/common/inv_sensors/inv_sensors_timestamp.c | 134 ++++----
 drivers/iio/common/ms_sensors/ms_sensors_i2c.c     |   2 +-
 drivers/iio/humidity/hid-sensor-humidity.c         |  14 +-
 drivers/iio/proximity/as3935.c                     |   4 +-
 drivers/iio/proximity/d3323aa.c                    |   2 +-
 drivers/iio/proximity/hx9023s.c                    |  16 +-
 drivers/iio/proximity/irsd200.c                    |   2 +-
 drivers/iio/proximity/mb1232.c                     |   4 +-
 drivers/iio/proximity/srf04.c                      |   4 +-
 drivers/iio/proximity/sx9360.c                     |  29 +-
 drivers/iio/proximity/sx_common.c                  |   2 +-
 drivers/iio/proximity/vcnl3020.c                   |   6 +-
 drivers/iio/proximity/vl53l0x-i2c.c                |   4 +-
 drivers/iio/temperature/hid-sensor-temperature.c   |  14 +-
 drivers/infiniband/hw/ionic/ionic_lif_cfg.c        |   2 +-
 drivers/infiniband/hw/ionic/ionic_res.h            |  23 +-
 drivers/infiniband/hw/mlx5/devx.c                  |   6 +-
 drivers/infiniband/hw/mlx5/main.c                  |   3 +-
 drivers/infiniband/sw/siw/siw.h                    |   1 +
 drivers/infiniband/sw/siw/siw_mem.c                |   2 +-
 drivers/infiniband/ulp/rtrs/rtrs-clt.c             |   8 +-
 drivers/infiniband/ulp/srpt/ib_srpt.c              |  21 +-
 drivers/infiniband/ulp/srpt/ib_srpt.h              |   4 +-
 drivers/input/joystick/xpad.c                      |   5 +
 drivers/input/misc/da7280.c                        |   1 -
 drivers/input/mouse/cyapa.c                        |   4 +-
 drivers/input/mouse/trackpoint.c                   |   2 +
 drivers/input/mouse/trackpoint.h                   |   1 +
 drivers/input/touchscreen/goodix_fwupload.c        |   4 +-
 drivers/iommu/iommufd/pages.c                      |  15 +-
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/irqchip/irq-gic-v4.c                       |  39 ++-
 drivers/md/dm-cache-target.c                       |  14 +-
 drivers/md/dm-ioctl.c                              |   2 +-
 drivers/md/dm-table.c                              | 146 +++++----
 drivers/md/dm.c                                    |   2 +-
 drivers/md/dm.h                                    |  18 +-
 drivers/memory/tegra/tegra186.c                    |   1 +
 drivers/memory/tegra/tegra210-emc-core.c           |  16 +-
 drivers/net/dsa/b53/b53_common.c                   | 209 +++++++++---
 drivers/net/dsa/b53/b53_priv.h                     |   4 +
 drivers/net/dsa/b53/b53_regs.h                     |   1 +
 drivers/net/dsa/b53/b53_srab.c                     |   2 +-
 drivers/net/dsa/bcm_sf2.c                          |   4 +
 drivers/net/dsa/ocelot/felix.c                     |  13 +-
 drivers/net/ethernet/broadcom/asp2/bcmasp.c        |   2 +-
 drivers/net/ethernet/broadcom/bcm4908_enet.c       | 143 ++++++---
 drivers/net/ethernet/broadcom/bcmsysport.c         |  20 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  47 +++
 drivers/net/ethernet/broadcom/genet/bcmgenet.c     |  19 +-
 drivers/net/ethernet/broadcom/tg3.c                |  43 ++-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c |   4 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   |  28 +-
 drivers/net/ethernet/freescale/gianfar.c           |   1 +
 drivers/net/ethernet/google/gve/gve.h              |   7 +-
 drivers/net/ethernet/google/gve/gve_adminq.c       |   4 +-
 .../net/ethernet/google/gve/gve_buffer_mgmt_dqo.c  |   4 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  49 ++-
 drivers/net/ethernet/google/gve/gve_rx.c           |   8 +-
 drivers/net/ethernet/google/gve/gve_utils.c        |  12 +-
 drivers/net/ethernet/google/gve/gve_utils.h        |   2 +-
 drivers/net/ethernet/intel/e1000/e1000_main.c      |   3 +-
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c     |   9 +-
 drivers/net/ethernet/intel/iavf/iavf_adminq.c      |   1 +
 drivers/net/ethernet/intel/iavf/iavf_main.c        |   1 +
 drivers/net/ethernet/intel/iavf/iavf_ptp.c         |  12 +
 drivers/net/ethernet/intel/ice/devlink/devlink.c   |   2 +-
 drivers/net/ethernet/intel/ice/ice_tc_lib.c        |   3 +-
 .../net/ethernet/marvell/prestera/prestera_main.c  |  17 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   2 +-
 .../mellanox/mlx5/core/en_accel/en_accel.h         |   5 +-
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h        |  21 ++
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c  |   3 +-
 .../mellanox/mlx5/core/steering/hws/fs_hws.c       |   2 +
 .../mellanox/mlx5/core/steering/sws/dr_icm_pool.c  |  32 +-
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h        |   3 +-
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c    |   3 +
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c       |  89 ++++--
 drivers/net/ethernet/microchip/encx24j600.c        |   3 +-
 drivers/net/ethernet/qualcomm/qca_spi.c            |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwmac1000_dma.c    |   8 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c     |   8 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  18 +-
 drivers/net/hamradio/mkiss.c                       |   8 +
 drivers/net/tun.c                                  |  70 +++-
 drivers/net/usb/smsc75xx.c                         |   8 +
 drivers/net/wireless/ath/ath10k/core.c             |   1 -
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 -
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c       |  12 +-
 drivers/net/wireless/realtek/rtw89/core.c          |  12 -
 drivers/net/wireless/virtual/mac80211_hwsim.c      |   2 +-
 drivers/nvme/common/auth.c                         |   6 +-
 drivers/nvme/host/core.c                           |  11 +-
 drivers/nvme/host/ioctl.c                          |   7 +-
 drivers/nvme/host/multipath.c                      |   7 +
 drivers/nvme/host/nvme.h                           |  13 +-
 drivers/nvme/host/sysfs.c                          |   3 +
 drivers/nvme/host/tcp.c                            | 172 ++++++++--
 drivers/nvme/target/admin-cmd.c                    |  51 ++-
 drivers/nvme/target/fabrics-cmd.c                  |   3 +
 drivers/nvme/target/fc.c                           |  13 +-
 drivers/nvme/target/fcloop.c                       |   2 +
 drivers/nvme/target/io-cmd-file.c                  |  47 ++-
 drivers/nvme/target/loop.c                         |   1 +
 drivers/nvme/target/pr.c                           |  10 +-
 drivers/nvme/target/tcp.c                          |  42 ++-
 drivers/nvme/target/zns.c                          |   3 +-
 drivers/phy/ingenic/phy-ingenic-usb.c              |   1 -
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c     |   9 +-
 drivers/phy/ti/phy-ti-pipe3.c                      |  63 +++-
 drivers/reset/reset-scmi.c                         |   1 +
 drivers/reset/reset-spacemit.c                     |  18 +-
 drivers/s390/block/dasd.c                          |   5 +-
 drivers/s390/block/dasd_alias.c                    |   2 +-
 drivers/s390/block/dasd_eckd.c                     |  66 ++--
 drivers/s390/block/dasd_int.h                      |  17 +-
 drivers/s390/block/dcssblk.c                       |   3 +-
 drivers/scsi/ch.c                                  |   6 +-
 drivers/scsi/device_handler/scsi_dh_rdac.c         |   6 +-
 drivers/scsi/lpfc/lpfc_els.c                       |  29 +-
 drivers/scsi/lpfc/lpfc_hbadisc.c                   |  11 +-
 drivers/scsi/mpi3mr/mpi3mr.h                       |   1 +
 drivers/scsi/mpi3mr/mpi3mr_fw.c                    |  18 ++
 drivers/scsi/pm8001/pm8001_defs.h                  |   1 +
 drivers/scsi/pm8001/pm8001_init.c                  |  15 +-
 drivers/scsi/pm8001/pm80xx_hwi.c                   |  13 +-
 drivers/scsi/sd_zbc.c                              |   9 +-
 drivers/soundwire/qcom.c                           |   2 +
 drivers/spi/spi-tegra210-quad.c                    | 164 +++++++---
 drivers/spi/spi.c                                  |   4 -
 drivers/target/iscsi/iscsi_target.c                |  22 +-
 drivers/target/iscsi/iscsi_target_nego.c           |   6 +-
 drivers/target/target_core_alua.c                  |   7 +
 drivers/target/target_core_configfs.c              |  16 +-
 drivers/ufs/core/ufs-sysfs.c                       |  97 ++++--
 drivers/ufs/core/ufs_bsg.c                         |   4 +-
 drivers/ufs/core/ufshcd-priv.h                     |   8 +-
 drivers/ufs/core/ufshcd.c                          | 133 ++++----
 drivers/ufs/host/ufs-mediatek.c                    |  10 +
 drivers/usb/cdns3/cdns3-gadget.c                   |   6 +-
 drivers/usb/dwc3/dwc3-xilinx.c                     | 166 ++++++----
 drivers/usb/gadget/function/f_hid.c                |  41 ++-
 drivers/usb/gadget/function/f_uac1_legacy.c        |   8 +-
 drivers/usb/gadget/function/u_uac1_legacy.c        |  17 +-
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  34 ++
 drivers/vhost/net.c                                |   2 +-
 drivers/vhost/vhost.c                              |  12 +
 drivers/video/console/vgacon.c                     |   2 +
 drivers/video/fbdev/aty/radeon_base.c              |   3 +
 drivers/video/fbdev/core/fbcon.c                   |  41 ++-
 drivers/video/fbdev/core/fbcon.h                   |   1 +
 drivers/video/fbdev/fm2fb.c                        |   2 +-
 drivers/video/fbdev/macmodes.c                     |   2 +-
 drivers/video/fbdev/smscufx.c                      |  26 +-
 drivers/video/fbdev/sstfb.c                        |   3 +
 drivers/video/fbdev/valkyriefb.c                   |   3 +-
 drivers/video/fbdev/vfb.c                          |  18 +-
 drivers/w1/slaves/w1_therm.c                       |   8 +
 drivers/watchdog/npcm_wdt.c                        |  19 +-
 drivers/watchdog/rzg2l_wdt.c                       |   4 +-
 drivers/watchdog/rzv2h_wdt.c                       |  12 +-
 drivers/watchdog/stm32_iwdg.c                      |  29 +-
 fs/btrfs/btrfs_inode.h                             |   6 +
 fs/btrfs/delayed-inode.c                           |   3 +-
 fs/btrfs/direct-io.c                               |  22 +-
 fs/btrfs/fiemap.c                                  |   2 +
 fs/btrfs/file.c                                    |   7 +-
 fs/btrfs/inode.c                                   |   4 +-
 fs/btrfs/ioctl.c                                   |  15 +-
 fs/btrfs/reflink.c                                 |  60 +++-
 fs/btrfs/send.c                                    |  98 +++++-
 fs/btrfs/volumes.c                                 |   9 +-
 fs/btrfs/zstd.c                                    |   8 +-
 fs/crypto/keysetup.c                               |  14 +-
 fs/direct-io.c                                     |  15 +-
 fs/ext4/ext4.h                                     |   2 +-
 fs/ext4/extents.c                                  |   2 +-
 fs/ext4/inline.c                                   |   6 +
 fs/ext4/inode.c                                    |  36 +--
 fs/ext4/move_extent.c                              |   1 +
 fs/ext4/xattr.c                                    |  12 +
 fs/fuse/dev.c                                      |   4 +-
 fs/fuse/dev_uring.c                                |   7 +-
 fs/fuse/dir.c                                      |  12 +-
 fs/fuse/file.c                                     |   5 +
 fs/fuse/readdir.c                                  |  27 +-
 fs/fuse/virtio_fs.c                                |   9 +-
 fs/fuse/xattr.c                                    |   2 +-
 fs/hugetlbfs/inode.c                               |   2 +-
 fs/jbd2/journal.c                                  |   3 +
 fs/nfs/flexfilelayout/flexfilelayout.c             |  12 +
 fs/nfs/flexfilelayout/flexfilelayout.h             |   1 +
 fs/ocfs2/dlmfs/userdlm.c                           |  12 +-
 fs/ocfs2/dlmglue.c                                 |  19 +-
 fs/ocfs2/inode.c                                   |  17 +-
 fs/ocfs2/journal.c                                 |  30 +-
 fs/ocfs2/journal.h                                 |  17 +-
 fs/ocfs2/mmap.c                                    |  12 +-
 fs/ocfs2/ocfs2.h                                   |   1 +
 fs/ocfs2/super.c                                   |   1 +
 fs/overlayfs/dir.c                                 |  12 +-
 fs/overlayfs/namei.c                               | 352 ++++++++++++---------
 fs/overlayfs/overlayfs.h                           |  15 +-
 fs/overlayfs/params.c                              |  45 ++-
 fs/overlayfs/params.h                              |   2 +
 fs/overlayfs/super.c                               |  17 +-
 fs/smb/client/cifs_fs_sb.h                         |   2 +
 fs/smb/client/cifsacl.c                            |   6 +-
 fs/smb/client/cifsfs.c                             |  20 +-
 fs/smb/client/cifsglob.h                           |   6 +
 fs/smb/client/cifsproto.h                          |   2 +
 fs/smb/client/dfs.c                                |  77 ++++-
 fs/smb/client/file.c                               | 139 +++++++-
 fs/smb/client/misc.c                               |   6 +-
 fs/smb/client/netmisc.c                            |   3 +-
 fs/smb/client/readdir.c                            |   3 +-
 fs/smb/client/smb2ops.c                            |   9 +-
 fs/smb/client/smb2pdu.c                            | 123 ++++++-
 fs/smb/client/smb2proto.h                          |   9 +
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/trace.h                              |   1 +
 fs/smb/client/transport.c                          |   5 +
 fs/smb/server/smb2pdu.c                            |  82 +++--
 fs/smb/server/smb_common.c                         |  34 +-
 fs/smb/server/smb_common.h                         |   5 +
 fs/smb/server/smbacl.c                             |   9 +-
 fs/smb/server/vfs.c                                |   4 +
 fs/smb/server/vfs_cache.h                          |   2 +
 fs/userfaultfd.c                                   |  19 ++
 fs/xfs/xfs_bmap_util.c                             |  11 +-
 fs/xfs/xfs_rtalloc.c                               |   6 +-
 fs/xfs/xfs_super.c                                 |   2 +-
 fs/zonefs/file.c                                   |   9 +-
 include/asm-generic/tlb.h                          |   4 +-
 include/linux/arm-smccc.h                          |   7 +
 include/linux/bpf.h                                |  31 +-
 include/linux/cpufreq.h                            |   3 +
 include/linux/efi.h                                |   3 +
 include/linux/filter.h                             |  14 +-
 include/linux/firmware/imx/sm.h                    |   6 +
 include/linux/ftrace.h                             |   2 +-
 include/linux/if_vlan.h                            |  25 +-
 include/linux/iio/common/inv_sensors_timestamp.h   |  43 +--
 include/linux/io_uring/cmd.h                       |  22 +-
 include/linux/io_uring_types.h                     |   1 -
 include/linux/kasan.h                              |  15 +-
 include/linux/key.h                                |   4 +-
 include/linux/maple_tree.h                         |  48 +--
 include/linux/mm.h                                 | 128 ++++++--
 include/linux/net.h                                |   2 +-
 include/linux/nsc_gpio.h                           |   2 +-
 include/linux/page-isolation.h                     |   2 +
 include/linux/pageblock-flags.h                    |   6 +-
 include/linux/perf_event.h                         |   1 +
 include/linux/pgtable.h                            |  24 ++
 include/linux/skbuff.h                             |   2 +
 include/linux/tcp.h                                |   6 +-
 include/linux/uprobes.h                            |   5 +
 include/linux/userfaultfd_k.h                      |   5 +
 include/net/ax25.h                                 |   1 +
 include/net/bluetooth/hci_core.h                   |   9 +-
 include/net/bluetooth/l2cap.h                      |   1 +
 include/net/codel.h                                |   5 +
 include/net/codel_impl.h                           |  16 +-
 include/net/dropreason-core.h                      |   9 +
 include/net/inet_hashtables.h                      |   2 +
 include/net/ip_vs.h                                |   2 +-
 include/net/net_namespace.h                        |   1 +
 include/net/netns/mpls.h                           |   2 +
 include/net/netrom.h                               |   1 +
 include/net/request_sock.h                         |  12 +-
 include/net/rose.h                                 |   1 +
 include/net/sctp/auth.h                            |   3 +
 include/scsi/scsi_proto.h                          |   3 +
 include/trace/events/hugetlbfs.h                   |   2 +-
 include/vdso/math64.h                              |  13 +-
 io_uring/uring_cmd.c                               |  18 +-
 kernel/bpf/arena.c                                 |  13 +-
 kernel/bpf/btf.c                                   |  30 +-
 kernel/bpf/cgroup.c                                |  25 +-
 kernel/bpf/core.c                                  |  12 +-
 kernel/bpf/helpers.c                               |  52 ++-
 kernel/bpf/inode.c                                 |  10 +-
 kernel/bpf/syscall.c                               |  33 +-
 kernel/bpf/verifier.c                              |  39 ++-
 kernel/cgroup/cpuset.c                             |  21 +-
 kernel/cgroup/rstat.c                              |   1 +
 kernel/dma/coherent.c                              |  11 +-
 kernel/dma/pool.c                                  |  11 +-
 kernel/dma/swiotlb.c                               |  35 +-
 kernel/events/core.c                               |  44 ++-
 kernel/events/uprobes.c                            |   9 +
 kernel/futex/core.c                                |  10 +-
 kernel/kprobes.c                                   |  55 +++-
 kernel/rcu/tree_nocb.h                             |   6 +-
 kernel/sched/core.c                                |   8 +-
 kernel/sched/core_sched.c                          |   3 +-
 kernel/sched/ext.c                                 | 146 +++++----
 kernel/sched/sched.h                               |  28 +-
 kernel/trace/bpf_trace.c                           |  14 +-
 kernel/trace/fgraph.c                              |  45 +--
 kernel/trace/ring_buffer.c                         |  11 +-
 kernel/trace/trace.c                               |   8 +-
 kernel/trace/trace.h                               |   2 +
 kernel/trace/trace_events_filter.c                 |  98 ++++--
 kernel/trace/trace_events_hist.c                   |  25 +-
 kernel/trace/trace_events_trigger.c                |   2 +
 kernel/trace/trace_events_user.c                   |  12 +
 kernel/trace/trace_osnoise.c                       |   8 +
 kernel/trace/trace_probe.c                         |  59 +++-
 kernel/trace/trace_recursion_record.c              |  17 +-
 kernel/vhost_task.c                                |   9 +
 kernel/workqueue.c                                 |   9 +
 lib/fault-inject.c                                 |   8 +-
 lib/maple_tree.c                                   | 120 +++++--
 lib/test_xarray.c                                  |  70 ++++
 lib/xarray.c                                       |   8 +-
 mm/damon/core.c                                    |   5 +-
 mm/damon/tests/sysfs-kunit.h                       |   9 +
 mm/filemap.c                                       |  35 +-
 mm/gup.c                                           |  32 +-
 mm/huge_memory.c                                   |  64 +++-
 mm/hugetlb.c                                       |  13 +-
 mm/hugetlb_vmemmap.c                               |  36 +--
 mm/internal.h                                      |  25 +-
 mm/kasan/common.c                                  |  13 +-
 mm/kasan/generic.c                                 |  17 +-
 mm/kasan/kasan.h                                   |  34 +-
 mm/kasan/kasan_test_c.c                            | 139 ++++++++
 mm/khugepaged.c                                    |   6 +
 mm/memfd.c                                         |   7 +
 mm/memory.c                                        |  46 ++-
 mm/memory_hotplug.c                                |  18 +-
 mm/mempolicy.c                                     |  13 +-
 mm/migrate.c                                       |  21 ++
 mm/mmu_gather.c                                    |  10 +-
 mm/mmzone.c                                        |  10 +-
 mm/page_alloc.c                                    | 215 ++++++++++---
 mm/page_isolation.c                                | 194 ++++++------
 mm/rmap.c                                          |   2 +-
 mm/shmem.c                                         |   7 +-
 mm/slub.c                                          |  13 +-
 mm/swap.c                                          |  26 ++
 mm/swapfile.c                                      |   5 +
 mm/userfaultfd.c                                   |  49 ++-
 mm/vma.c                                           |  28 +-
 net/8021q/vlan_dev.c                               |  45 +--
 net/8021q/vlan_netlink.c                           |  10 +-
 net/8021q/vlanproc.c                               |  12 +-
 net/ax25/af_ax25.c                                 |   9 +
 net/ax25/ax25_std_timer.c                          |  11 +-
 net/ax25/ax25_subr.c                               |  27 ++
 net/bluetooth/hci_conn.c                           | 105 ++++--
 net/bluetooth/hci_core.c                           |  83 ++++-
 net/bluetooth/hci_debugfs.c                        |  32 +-
 net/bluetooth/hci_event.c                          |   9 +-
 net/bluetooth/hci_sync.c                           |  31 +-
 net/bluetooth/l2cap_core.c                         |  95 +++---
 net/bluetooth/mgmt.c                               | 337 +++++++++++++++-----
 net/bluetooth/mgmt_config.c                        |  10 +-
 net/bluetooth/mgmt_util.c                          |  23 +-
 net/bluetooth/msft.c                               | 118 +++++--
 net/bluetooth/smp.c                                |  58 +++-
 net/bridge/br_input.c                              |  18 +-
 net/core/dev.c                                     | 188 ++++++++---
 net/core/dev.h                                     |   2 +
 net/core/filter.c                                  |  23 +-
 net/core/skbuff.c                                  |  45 ++-
 net/core/skmsg.c                                   |   4 +-
 net/core/sock.c                                    |   4 +-
 net/core/sock_reuseport.c                          |  16 +-
 net/dsa/tag_brcm.c                                 |   7 +-
 net/ieee802154/socket.c                            |   4 +
 net/ipv4/af_inet.c                                 |   5 +-
 net/ipv4/inet_connection_sock.c                    |  29 +-
 net/ipv4/ip_fragment.c                             |   2 +
 net/ipv4/ip_input.c                                |   6 +
 net/ipv4/syncookies.c                              |   7 +
 net/ipv4/tcp.c                                     |   2 +
 net/ipv4/tcp_input.c                               |   2 +-
 net/ipv6/af_inet6.c                                |   8 +-
 net/ipv6/calipso.c                                 |   5 +-
 net/ipv6/ip6_fib.c                                 |  14 +-
 net/ipv6/ip6_input.c                               |   4 +
 net/ipv6/ip6_offload.c                             |   8 +
 net/ipv6/ip6mr.c                                   |   2 +-
 net/ipv6/ipv6_sockglue.c                           |  95 ------
 net/ipv6/mcast.c                                   |  10 +-
 net/ipv6/mcast_snoop.c                             |   3 +-
 net/ipv6/route.c                                   |  51 +--
 net/ipv6/syncookies.c                              |   6 +
 net/ipv6/udp.c                                     |   7 +-
 net/mac802154/llsec.c                              |   2 +
 net/mpls/af_mpls.c                                 |  37 ++-
 net/mptcp/protocol.c                               |   3 +-
 net/netfilter/ipvs/ip_vs_conn.c                    |   6 +-
 net/netfilter/ipvs/ip_vs_ctl.c                     |  30 +-
 net/netfilter/ipvs/ip_vs_ftp.c                     |  20 +-
 net/netfilter/ipvs/ip_vs_lblc.c                    |   8 +-
 net/netfilter/ipvs/ip_vs_lblcr.c                   |  13 +-
 net/netfilter/ipvs/ip_vs_sync.c                    |  42 ++-
 net/netlink/af_netlink.c                           |  42 ++-
 net/netlink/diag.c                                 |  18 +-
 net/netrom/af_netrom.c                             |   7 +
 net/netrom/nr_in.c                                 | 107 +++++--
 net/netrom/nr_out.c                                |  10 +
 net/netrom/nr_timer.c                              |   9 +-
 net/openvswitch/flow.c                             |   3 +-
 net/packet/af_packet.c                             |  40 ++-
 net/qrtr/ns.c                                      |  21 +-
 net/rose/af_rose.c                                 |   5 +
 net/rose/rose_in.c                                 |  16 +-
 net/rose/rose_out.c                                |  21 ++
 net/rose/rose_timer.c                              |  10 +-
 net/sched/bpf_qdisc.c                              |  27 ++
 net/sctp/auth.c                                    |  75 +++++
 net/sctp/ipv6.c                                    |   5 +-
 net/sctp/sm_make_chunk.c                           |   3 +
 net/sctp/socket.c                                  |  12 +-
 net/sunrpc/xprtrdma/frwr_ops.c                     |  89 ++++--
 net/sunrpc/xprtrdma/transport.c                    |   2 +
 net/sunrpc/xprtrdma/verbs.c                        |  16 +-
 net/sunrpc/xprtrdma/xprt_rdma.h                    |  10 +-
 net/tls/tls_device.c                               |  10 +-
 net/xdp/xsk.c                                      |   3 +-
 net/xfrm/xfrm_interface_core.c                     |   8 +
 net/xfrm/xfrm_output.c                             |  20 +-
 rust/Makefile                                      |   2 +-
 rust/kernel/iov.rs                                 |   2 +-
 rust/kernel/str.rs                                 |   4 +-
 security/commoncap.c                               |  45 +--
 security/keys/big_key.c                            |  16 +-
 security/keys/key.c                                |   4 +
 security/keys/keyctl_pkey.c                        | 124 ++++++--
 security/keys/trusted-keys/trusted_core.c          |  15 +-
 security/landlock/errata/abi-4.h                   |  21 ++
 security/landlock/ruleset.h                        |  13 +-
 security/selinux/hooks.c                           |   5 +-
 sound/core/oss/pcm_oss.c                           |   4 +-
 sound/core/pcm_native.c                            |  63 ++--
 sound/core/sound_oss.c                             |  35 +-
 sound/firewire/fcp.c                               |   5 +-
 sound/firewire/fireworks/fireworks_transaction.c   |   4 +-
 sound/hda/codecs/realtek/alc269.c                  |   7 +-
 sound/hda/codecs/side-codecs/tas2781_hda_spi.c     |   1 +
 sound/hda/controllers/intel.c                      |   5 +-
 sound/soc/amd/acp/acp-legacy-common.c              |   5 +-
 sound/soc/codecs/aw88166.c                         |   2 +-
 sound/soc/codecs/aw88399-lib.c                     |   2 +-
 sound/soc/codecs/wm8962.c                          |   2 +-
 sound/soc/fsl/fsl_asrc.c                           |  22 ++
 sound/soc/fsl/fsl_asrc_m2m.c                       |  30 +-
 sound/soc/fsl/fsl_easrc.c                          |  10 +
 sound/soc/qcom/qdsp6/audioreach.c                  |  10 +-
 sound/soc/qcom/qdsp6/q6apm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6asm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c          |  14 +-
 sound/soc/qcom/qdsp6/topology.c                    |   4 +-
 sound/soc/sof/control.c                            |   5 +
 sound/soc/sof/intel/lnl.c                          |  17 +-
 sound/usb/quirks.c                                 |   2 +-
 tools/bootconfig/main.c                            |  29 +-
 tools/bootconfig/samples/exp-good-mixed-kv1.bconf  |   7 +
 tools/bootconfig/samples/good-mixed-kv1.bconf      |   5 +
 tools/bootconfig/scripts/bconf2ftrace.sh           |  21 +-
 tools/bootconfig/scripts/ftrace2bconf.sh           |   5 +-
 tools/bootconfig/test-bootconfig.sh                |   6 +
 tools/gpio/gpio-event-mon.c                        |   4 +-
 tools/gpio/gpio-hammer.c                           |   4 +-
 tools/gpio/lsgpio.c                                |   3 +-
 tools/objtool/check.c                              |   4 +
 tools/perf/builtin-record.c                        |   4 +-
 tools/testing/radix-tree/maple.c                   |  13 +-
 tools/testing/selftests/cgroup/test_cpuset_prs.sh  |   7 +
 .../selftests/damon/sysfs_memcg_path_leak.sh       |   3 +
 .../selftests/drivers/s390x/uvdevice/Makefile      |  19 +-
 tools/testing/selftests/landlock/fs_test.c         |  54 ++++
 tools/testing/shared/maple-shared.h                |  33 ++
 tools/testing/vma/vma_internal.h                   |   4 +
 682 files changed, 10277 insertions(+), 4044 deletions(-)


