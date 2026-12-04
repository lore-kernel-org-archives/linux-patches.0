Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379051;
	b=mtdxXhA4YxN7uKFkzFQdBE3i70f7siNmdAE9Oj94DPHcov9Xzx8VcEebicOHSaZwg7e+
	 D8iNIYypfj/k5H0ef8lMmjZRU+kQpIlk5T8lZxUkueuc0OjvjenLC5jsbWnorvAor7Wly
	 Mts4W4tZXPnm8XOVjH65boo10GOxxOTD6EoyhsIVlKMP72JGISwl5sDJY8GLi+uIpWuuO
	 BeyHtouK0cn21G10KtO7m1zKkIEq6t+vqyK+sU++qBn42Ce52suTUq/24o6mDNqkAekR6
	 ZgXwYcaY1C6hEfLh7+kA2MUYLuPM77Y0K4OpUB957HnEpXB9WyhV1Uy7IC6tn1cS3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=ACi4R0jQuokZk4DQmiK5d52wTZfcfclMdl3RxILrJ+Y=;
	b=UdYKS2h83+gn7eZgfx9eDpLtipnsd8qazcYdsWc3SU4YWFEWx0xIo/Lv9/Jw5a+1+LsV
	 IxfOq4/8vfBfZx3DkUSi0Gol/hzankDMGUw3euUuylRQOCkIBGtq5Ky46dcT1BqbnUQtx
	 7F21VJRnpTdhmVHpHS5u9rU7SUdY1IqpedBDUM0ZsvZ8rrUYE7sVRj8z4NaNQGUW4/ND0
	 kRwOFdKI3ySp5QGTJWhqRxzmuMj1E1EoayON9mh4QsB4Syk4M1xBAPZjYOeFneC+RgEsg
	 kxo6wM6326mKzZ9g754dkrH9dxWbda2/ARzvVbM42Iu/qYM4W/5Ax92TlVvLMMd+DlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yD5xK8O6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79993606A322;
	Fri,  4 Dec 2026 10:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yD5xK8O6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3370A1F0092C;
	Fri,  4 Dec 2026 10:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379051;
	bh=ACi4R0jQuokZk4DQmiK5d52wTZfcfclMdl3RxILrJ+Y=;
	h=From:To:Cc:Subject:Date;
	b=yD5xK8O6lorqSBA4KVBDphHSwHcBubFGmFwCe1SAEhyZQSwM3Ywz/iUtaHngLoHOF
	 Kjg+kNN+Uv+8Qf/HUwZtbDepK2NklbtPfSNG2DSUX+dpOP9GCiUwjGFQhrhL+wviPO
	 yXGLaQhSRZMlCsuGYG+0glWT0Q89cRsy4r5e3Z8o=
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
Subject: [PATCH 6.12 000/555] 6.12.121-rc1 review
Date: Fri,  4 Dec 2026 19:00:43 +0900
Message-ID: <20261204100603.988357525@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.12.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.12.121-rc1
X-KernelTest-Deadline: 2026-12-06T10:06+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.12.121 release.
There are 555 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.12.121-rc1

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Ruben Wauters <ruben.wauters@linux.dev>
    drm/gud: fix potential divide error due to optimisation

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: free the label of lines released after their chip was removed

Adrian Ambrozewicz <aambrozewicz@nvidia.com>
    gpiolib: wait for pending label frees before cleaning up desc_srcu

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: don't overwrite the entire flags field in gpiod_free_commit()

Cooper Morgan <ext-github@cwooper.dev>
    drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets

Christoph Hellwig <hch@lst.de>
    direct-io: remove IOCB_NOWAIT support

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: consume TLS records without application data

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: move the TLS record read loop into a helper

Martin Belanger <martin.belanger@dell.com>
    nvme-tcp: use an aligned buffer for the TLS record type

Bart Van Assche <bvanassche@acm.org>
    block: Remove queue freezing from several sysfs store callbacks

Nathan Chancellor <nathan@kernel.org>
    rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: don't overwrite the entire flags field in gpiod_get_direction()

Carlos Bilbao <carlos.bilbao@kernel.org>
    scsi: target: iscsi: reject invalid size Extended CDB AHS

Chris J Arges <carges@cloudflare.com>
    net: prevent receive header offset overflow during decapsulation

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

Matthew Wilcox (Oracle) <willy@infradead.org>
    filemap: Add folio_next_pos()

Max Kellermann <max.kellermann@ionos.com>
    mm: constify pagemap related test/getter functions

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Prevent rt6_insert_exception() for dying fib6_info.

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: codel: bound the dropping loop per dequeue call

Sam James <sam@gentoo.org>
    crypto: nx - fix nx_crypto_ctx_exit argument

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
    tracing/filters: Check for missing operand after operator in parse_pred()

David Carlier <devnexen@gmail.com>
    tracing/user_events: Don't free an event that a dynamic event still references

Chaosheng Qu <chaosheng.qu.linux@gmail.com>
    tracing/osnoise: Don't start a kthread in timerlat user-space mode

koraynilay <koray.fra@gmail.com>
    smb: client: fix times assignments in cifs_posix_to_fattr()

koraynilay <koray.fra@gmail.com>
    smb: client: fix negative timestamps being read from smb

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
    nvmet: use overflow-safe range checks in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: handle short reads and writes in the file backend

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-tcp: only wait for in-capsule data for inline SGLs

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-fc: reject duplicate queue IDs on Create Connection

Yaohan Li <shunsheng1218@gmail.com>
    nvme: stop asynchronous event work before ANA teardown

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: reject invalid reconnect_delay sysfs values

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

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix use-after-free of fs->tag on device removal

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

Nathan Chancellor <nathan@kernel.org>
    qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()

Shrikanth Hegde <sshegde@linux.ibm.com>
    PPC32: Fix hard_irq_disable to follow tracing and lockdep state

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_FILE_THPS on cross-node migration

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE

Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
    mm/filemap: stop fault-around when the walk steps back

Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
    mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test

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

Jaeyeong Lee <lee@jaeyeong.cc>
    net/tls: serialize context removal in tls_device_down()

Nathan Chancellor <nathan@kernel.org>
    mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: fix rcu reader NULL dereference after the tree is emptied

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

Rosen Penev <rosenp@gmail.com>
    hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take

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

Alexandre Becholey <alex@becholey.ch>
    gpio: ljca: Validate the pin index of interrupt events

Junyoung Jang <graypanda.inzag@gmail.com>
    fuse: skip dcache instantiation for readdirplus names with embedded NUL

Miklos Szeredi <mszeredi@redhat.com>
    fuse: limit name size in listxattr

Miklos Szeredi <mszeredi@redhat.com>
    fuse: fix possible UAF in fuse_direntplus_link()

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

Aristeu Rozanski <aris@redhat.com>
    EDAC/i5000: Fix slot number passed to determine_mtr()

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Serialize restricted DMA pool initialization

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Properly tear down the default pool on exit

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

Julius Bairaktaris <julius@bairaktaris.de>
    ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: only disconnect the route a mixer control owns

Ben Cressey <ben@cressey.dev>
    arm64: kexec: use a typed entry to fix kCFI oops

Vineet Gupta <vgupta@kernel.org>
    ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Ye Weihua <yeweihua4@huawei.com>
    ALSA: pcm: oss: Restore params flag after failed reconfiguration

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate command body sizes before parsing

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: return an error when a shared GB surface has no backup buffer

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: reserve dumb buffers while detaching their surfaces

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log MOB limits outside the manager spinlock

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log missing primary planes only once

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
    drm/vc4: Start shader code at varying offsets in its BO

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Fix off-by-one in the shader record BO handle check

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Clear the slice caches before resetting a stalled GPU

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Check for a validated shader before reading its thread mode

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Hold a runtime PM reference while allocating the binner BO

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

Andrei Krautsou <an9949an@gmail.com>
    drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Jackie Liu <liuyun01@kylinos.cn>
    drm/amd/display: Fix logger leak on perf trace allocation failure

Wang Jiang <jiangwang@kylinos.cn>
    drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Joshua Horne <hornejd@etsu.edu>
    drm/amd/pm: send smu8 sclk level indices, not the level mask

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/radeon: only unregister the ATPX handler if we registered it

Andrey Misiurov <amisiurov@cloudlinux.com>
    drm/radeon: Bound GPIO I2C table entry count from VBIOS

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau: do not return early from a synchronous VM_BIND

Dave Airlie <airlied@redhat.com>
    drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)

Shigeaki Asai <y-asai.0816@docomonet.jp>
    drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Imre Deak <imre.deak@intel.com>
    drm/i915/pps: Reset PPS state after TypeC port init on resume

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    drm/gud: avoid divide error in gud_stats_debugfs

Zizhi Wo <wozizhi@huawei.com>
    block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf, sockmap: Clear the redirect target after the stream parser runs

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: validate ngpios before use

Sahaj Chaudhari <sahaj123.sc@gmail.com>
    gpio: davinci: use controller-specific MMIO for BINTEN

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: davinci: use generic device properties

Peter Zijlstra <peterz@infradead.org>
    perf: Fix sigtrap vs fast-switch

Peter Zijlstra <peterz@infradead.org>
    perf: Fix sigtrap for software events

Tengda Wu <wutengda@huaweicloud.com>
    perf: Prevent duplicate sigtrap task work enqueue

Shravya KN <shravya.k-n@broadcom.com>
    tg3: Fix heap overflow in unbuffered NVRAM write path

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Skip management FW version when APE firmware is not ready

Pavan Chebbi <pavan.chebbi@broadcom.com>
    tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported

Linus Torvalds <torvalds@linux-foundation.org>
    net: dpaa2-eth: fix objtool warning and logic bug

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
    bpf: Zero bpf_list_head in copies of map values

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for dumps of xlated insns

Altgelt, Max (Nextron) <max.altgelt@nextron-systems.com>
    bpf: don't skip other information if xlated_prog_insns is skipped

Alexei Starovoitov <ast@kernel.org>
    bpf: Give syscall programs without CAP_PERFMON the base helpers only

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix reads past an enum in prints of BTF data

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix NULL dereference in XDP redirect from async callbacks

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not fill jited line info for a hidden subprog

Alexei Starovoitov <ast@kernel.org>
    bpf: Add the symbol of a prog before its id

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

Alexei Starovoitov <ast@kernel.org>
    bpf: Save irq flags on the stack when freeing a list head or rb root

Kaitao Cheng <chengkaitao@kylinos.cn>
    bpf: clear list node owner and unlink before drop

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

Zak Kemble <zakkemble@gmail.com>
    net: bcmgenet: use napi_complete_done return value

Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
    net: bcmasp: avoid refcount drain on probe

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror destination and source state tracking

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: use the correct override register 2 Gbps bit

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix the SRAB grant timeout check

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: initialize the jumbo frame size register offset

Saurabh Sengar <ssengar@linux.microsoft.com>
    workqueue: Skip redundant unbound updates during CPU bringup

Andrea Parri <parri.andrea@gmail.com>
    ftrace: Fix lost recursion records in ftrace_record_recursion()

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains

Patrick Delaunay <patrick.delaunay@foss.st.com>
    arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains

Shihuang Liu <shlomojune6@gmail.com>
    net: sock_reuseport: Check program type on the migration path

Alexei Starovoitov <ast@kernel.org>
    bpf: Let the bpf_fastcall boundary cover the longest pattern

Christian Göttsche <cgzones@googlemail.com>
    jbd2: set JBD2_LOADED under j_state_lock

Filipe Manana <fdmanana@suse.com>
    btrfs: fix delayed inode count leak after failure to delete inode ref

Filipe Manana <fdmanana@suse.com>
    btrfs: unfold transaction abort at __btrfs_update_delayed_inode()

Filipe Manana <fdmanana@suse.com>
    btrfs: abort transaction on failure to update inode after hole punching

Filipe Manana <fdmanana@suse.com>
    btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()

Arnav Kapoor <kapoorarnav43@gmail.com>
    ASoC: SOF: control: reject out-of-range enum values

Filipe Manana <fdmanana@suse.com>
    btrfs: fix race between concurrent sync direct IO writes

Boris Burkov <boris@bur.io>
    btrfs: downgrade the reflink source inode lock for tree walking

Boris Burkov <boris@bur.io>
    btrfs: pre-flush reflink source before taking inode locks

David Sterba <dsterba@suse.com>
    btrfs: use struct btrfs_inode inside btrfs_remap_file_range_prep()

David Sterba <dsterba@suse.com>
    btrfs: use struct btrfs_inode inside btrfs_remap_file_range()

David Sterba <dsterba@suse.com>
    btrfs: pass struct btrfs_inode to btrfs_double_mmap_unlock()

David Sterba <dsterba@suse.com>
    btrfs: pass struct btrfs_inode to btrfs_double_mmap_lock()

Cheng Yongkang <teel4res@gmail.com>
    btrfs: remove devid kobject when deleting a missing device

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params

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

Yevgeny Kliteynik <kliteyn@nvidia.com>
    net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Eric Dumazet <edumazet@kernel.org>
    net: clear skb->mac_len in skb_unset_mac_header()

Gal Pressman <gal@nvidia.com>
    net/mlx5e: Release FIB event work flows before dropping RTNL

Imre Kaloz <kaloz@kernel.org>
    net: marvell: prestera: disable port before changing its MAC mode

Jiayuan Chen <jiayuan.chen@linux.dev>
    ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check

Takashi Iwai <tiwai@suse.de>
    ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()

Thomas de Gruijter <thomasdegruijter@pm.me>
    Bluetooth: MSFT: Only enable the advertisement filter with monitors

Thomas de Gruijter <thomasdegruijter@pm.me>
    Bluetooth: MSFT: Record the filter state on Command Disallowed

Jiale Yao <yaojiale02@163.com>
    usb: cdns3: report endpoint reset timeout

Sang-Hoon Choi <csh0052@gmail.com>
    HID: nintendo: release the player ID when LED setup fails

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
    Bluetooth: hci_event: Fix not using key encryption size when its known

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
    firmware: arm_scmi: Unregister notifier on enable failure

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: imx: Validate MISC control response size

Zhengping Jiang <jiangzp@google.com>
    HID: vivaldi: avoid redundant feature report reads per usage

Shashikirana H K <shashikiranah@chromium.org>
    HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()

Julian Braha <julianbraha@gmail.com>
    firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n

Geert Uytterhoeven <geert+renesas@glider.be>
    firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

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

Karan Sanghavi <karansanghvi98@gmail.com>
    iio: invensense: Prevent possible integer overflow while multiplication

Jocelyn Falempe <jfalempe@redhat.com>
    drm/ast: Handle framebuffer from dma-buf

Moksh Panicker <mokshpanicker.7@gmail.com>
    iio: light: apds9306: fix PM reference leak in apds9306_read_data()

Julian Anastasov <ja@ssi.bg>
    ipvs: honor the overload state and do not enter it forever

Julian Anastasov <ja@ssi.bg>
    ipvs: read flags and seqs in master atomically

Myeonghun Pak <mhun512@gmail.com>
    iio: proximity: hx9023s: Allocate trigger before requesting IRQ

Christopher Hoover <ch@murgatroid.com>
    iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: unwind ZynqMP platform init on probe failure and remove

Andy Shevchenko <andriy.shevchenko@linux.intel.com>
    devres: Add devm_is_action_added() helper

Andy Shevchenko <andriy.shevchenko@linux.intel.com>
    devres: Move devm_*_action*() APIs to devres.h

Danilo Krummrich <dakr@kernel.org>
    devres: add devm_remove_action_nowarn()

Josef Bacik <josef@toxicpanda.com>
    w1: w1_therm: lock the list of slaves for the bulk read

Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
    usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths

Sean Anderson <sean.anderson@linux.dev>
    usb: dwc3: Always deassert xilinx resets

Ihor Urazov <z0rc3r@gmail.com>
    usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14

Josef Bacik <josef@toxicpanda.com>
    serial: core: respect runtime PM when sending x_char

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't fail writeback preparation if the task is dying

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't write back through O_DIRECT handles

Joseph Qi <joseph.qi@linux.alibaba.com>
    smb: client: hold server ref while queueing reconnect work

Daejun Park <daejun7.park@samsung.com>
    ovl: bump the impure dir version when linking a file with origin

Amir Goldstein <amir73il@gmail.com>
    ovl: fix leak of lowerdata redirect on ovl_get_inode() failure

Amir Goldstein <amir73il@gmail.com>
    ovl: do not read the flags of a put upper dentry in lookup

Christian Brauner <brauner@kernel.org>
    ovl: refactor ovl_lookup()

Miklos Szeredi <mszeredi@redhat.com>
    ovl: make redirect/metacopy rejection consistent

Vinicius Costa Gomes <vinicius.gomes@intel.com>
    ovl: use wrapper ovl_revert_creds()

Takashi Iwai <tiwai@suse.de>
    Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: PM: Avoid initializing power management for absent devices

Christopher Hoover <ch@murgatroid.com>
    iio: temperature: hid-sensor-temperature: Use per-instance callbacks

Josef Bacik <josef@toxicpanda.com>
    iio: adc: ad7923: add the AD7927 to the SPI ID table

Daejun Park <daejun7.park@samsung.com>
    dm: fail a REQ_PREFLUSH bio with data when its preflush fails

Ming-Hung Tsai <mtsai@redhat.com>
    dm: fix use-after-free when dm_get_device() widens the open mode

Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
    dm cache: validate the discard block size before narrowing

liuyong <pkfxxxing@gmail.com>
    smb: client: validate descriptor headers before query result allocation

Dan Carpenter <dan.carpenter@linaro.org>
    smb/client: Prevent error pointer dereference

Sasha Levin <sashal@kernel.org>
    selftests: net: reuseport_bpf_numa: include stdbool.h

Sasha Levin <sashal@kernel.org>
    Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"

Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
    Bluetooth: l2cap: defer conn param update to avoid conn->lock/hdev->lock inversion

Tejun Heo <tj@kernel.org>
    sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Fix updates of cached resolved frequency and index

Viresh Kumar <viresh.kumar@linaro.org>
    cpufreq: Avoid redundant target() calls for unchanged limits

Viresh Kumar <viresh.kumar@linaro.org>
    cpufreq: Introduce policy->boost_supported flag

Eric Dumazet <edumazet@google.com>
    vsock: do not leave dangling sk pointer in vsock_create()

Zihan Xi <zihanx@nebusec.ai>
    netfilter: nf_dup: preserve guard across NFQUEUE reinjection

Sebastian Andrzej Siewior <bigeasy@linutronix.de>
    netfilter: nf_dup{4, 6}: Move duplication check to task_struct

Kuniyuki Iwashima <kuniyu@amazon.com>
    socket: Print pf->create() when it does not clear sock->sk on failure.

Ignat Korchagin <ignat@cloudflare.com>
    net: warn, if pf->create does not clear sock->sk on error

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Switch ftrace ops when adding probe with post_handler

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Use guard() for external locks

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    jump_label: Define guard() for jump_label_lock

Thomas Weißschuh <thomas.weissschuh@linutronix.de>
    kprobes: Reduce preempt disable scope in check_kprobe_access_safe()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Validate re-registration earlier in register_kretprobe()

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Vlastimil Babka (SUSE) <vbabka@kernel.org>
    mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: don't undo another isolation in alloc_contig_range

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt

Gregory Price <gourry@gourry.net>
    page_alloc: allow migration of smaller hugepages during contig_alloc

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix error return and slot leak in __register_kprobe()

Gregory Price (Meta) <gourry@gourry.net>
    mm/hugetlb: retry the pool walk when the zonelist is rebuilt

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry allocations that raced with a zonelist rebuild

Gregory Price (Meta) <gourry@gourry.net>
    mm/mmzone: read each zoneref slot once when filtering by nodemask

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
    watchdog: rzv2h: Use pm_runtime_put_sync()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    watchdog: rz: Discard pm_runtime_put() return values

Tim Menninger <tmenninger@everpuredata.com>
    pNFS: avoid repeatedly cancelling I/O for the same lseg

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

Yuansheng Yang <0xbeac@gmail.com>
    KEYS: Protect pkey method checks against type removal

Mohammed EL Kadiri <med08elkadiri@gmail.com>
    keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Expand key->{datalen,quotalen} to unsigned int

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: proximity: sx9360: fix sampling frequency write and available range

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove IPV6_ADDRFORM.

Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
    tools/bootconfig: Close only opened braces in compact output

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    Bluetooth: btusb: fix use-after-free in force_poll_sync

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

Leon Hwang <leon.hwang@linux.dev>
    bpf: Disallow interpreter fallback for BPF_ADDR_PERCPU insn

Leon Hwang <leon.hwang@linux.dev>
    bpf: Disallow interpreter fallback for arena-related insns

Tiezhu Yang <yangtiezhu@loongson.cn>
    bpf: Reject programs with inlined helpers if JIT is not available

Tiezhu Yang <yangtiezhu@loongson.cn>
    bpf: Introduce jit_required flag and remove bpf_prog_has_kfunc_call()

Karl Mehltretter <kmehltretter@gmail.com>
    mtd: core: avoid double-free of OTP NVMEM device

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet

Cosmin Ratiu <cratiu@nvidia.com>
    xfrm: Don't clobber inner headers when already set

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Fix missing BTF kind checks in char pointer/array helpers

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/probes: Enable newly appended probe when target event is enabled

Zhao Feng <zhaofeng2@cmss.chinamobile.com>
    watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog

Chen Ni <nichen@iscas.ac.cn>
    watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Track DMA mapping state

Hyunjung Ko <hj351016@gmail.com>
    tpm: flush timeout work outside buffer_mutex to avoid deadlock

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Improve suspend-resume synchronization

Rongzheng Wang <testwrzwrz@gmail.com>
    xsk: defer software checksum until the skb is complete

Shashank Mohan Jain <jain.sm@gmail.com>
    errseq: don't let errseq_check_and_advance() hide later errors

Zijun Hu <quic_zijuhu@quicinc.com>
    errseq: eliminate special limitation for macro MAX_ERRNO

Anfernee Cao <anferneemelokc5@gmail.com>
    mmc: sunxi: fix clock and runtime PM leaks on probe failure

Binbin Zhou <zhoubinbin@loongson.cn>
    mmc: sunxi: Use devm_mmc_alloc_host() helper

Runyu Xiao <runyu.xiao@seu.edu.cn>
    mmc: omap: synchronize clock timer before disabling fclk

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Adopt guard() and scoped_guard()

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

Mark Bundschuh <mkbund@amazon.com>
    dm: fix infinite loop in dm_blk_do_report_zones()

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: fix use-after-free on TTLM disconnect

Eric Dumazet <edumazet@kernel.org>
    net: gro: invalidate frag0 after a pull

Hyunwoo Kim <imv4bel@gmail.com>
    tcp: fix request_sock use-after-free during Fast Open accept()

Jeremy Harris <jgh@exim.org>
    tcp: fastopen: note that a child socket was created

Hyunwoo Kim <imv4bel@gmail.com>
    tcp: do not coalesce segments after FIN

Breno Leitao <leitao@debian.org>
    net/mlx5e: Fix queue stats access to queues without stats

Mahanta Jambigi <mjambigi@linux.ibm.com>
    net/smc: fix link group ownership in handshake abort

Chen Linxuan <me@black-desk.cn>
    pidfd: restrict task access ioctls to the caller's pid namespace

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: snapshot the preferred zone against shrink rebuilds

Denis V. Lunev <den@openvz.org>
    virtio_balloon: quiesce balloon work before device shutdown

Denis V. Lunev <den@openvz.org>
    virtio_balloon: factor out virtballoon_quiesce()

Denis V. Lunev <den@openvz.org>
    virtio: add virtio_device_shutdown() helper

Michael S. Tsirkin <mst@redhat.com>
    virtgpu: don't reset on shutdown

Yuya Kusakabe <yuya.kusakabe@gmail.com>
    net: ipv6: keep room for the mac header in dst_dev_overhead()


-------------

Diffstat:

 Documentation/trace/boottime-trace.rst             |   8 +-
 Makefile                                           |   4 +-
 arch/arc/include/asm/io.h                          |  13 +-
 arch/arm64/boot/dts/st/stm32mp231.dtsi             |  16 +-
 arch/arm64/boot/dts/st/stm32mp233.dtsi             |   1 +
 arch/arm64/boot/dts/st/stm32mp251.dtsi             |  14 +
 arch/arm64/boot/dts/st/stm32mp253.dtsi             |   1 +
 arch/arm64/include/asm/kexec.h                     |   2 +
 arch/arm64/kernel/machine_kexec.c                  |   7 +-
 arch/arm64/kernel/relocate_kernel.S                |  11 +-
 arch/arm64/kernel/suspend.c                        |  23 +-
 arch/arm64/kernel/vmlinux.lds.S                    |   5 +-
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
 arch/riscv/kernel/efi.c                            |   2 +-
 arch/riscv/kernel/entry.S                          |   6 +-
 arch/s390/appldata/appldata_base.c                 |  12 +-
 arch/s390/kernel/cert_store.c                      | 108 ++--
 arch/x86/kernel/apic/msi.c                         |   2 +-
 arch/x86/kernel/cpu/mce/core.c                     |  18 +-
 block/blk-iocost.c                                 |   3 +-
 block/blk-settings.c                               |   2 +-
 block/blk-sysfs.c                                  |  19 +-
 block/ioctl.c                                      |  13 +-
 drivers/acpi/device_pm.c                           |  23 +-
 drivers/acpi/glue.c                                |   8 +-
 drivers/ata/libata-scsi.c                          |   2 +-
 drivers/base/devres.c                              |  50 +-
 drivers/bluetooth/btusb.c                          |  10 +-
 drivers/bluetooth/hci_qca.c                        |   1 +
 drivers/char/tpm/tpm-dev-common.c                  |  12 +-
 drivers/comedi/drivers/comedi_bond.c               |  24 +-
 drivers/cpufreq/cppc_cpufreq.c                     |  14 +-
 drivers/cpufreq/cpufreq.c                          | 147 ++++--
 drivers/cpufreq/freq_table.c                       |   4 +
 drivers/cpufreq/intel_pstate.c                     |  26 +-
 drivers/crypto/nx/nx.c                             |   2 +-
 drivers/dma/idxd/cdev.c                            |   1 +
 drivers/dma/sh/rcar-dmac.c                         |   4 +-
 drivers/dma/stm32/stm32-mdma.c                     |   1 +
 drivers/edac/i5000_edac.c                          |   4 +-
 drivers/firmware/arm_scmi/notify.c                 |   4 +-
 drivers/firmware/arm_scmi/transports/Kconfig       |   2 +-
 .../firmware/arm_scmi/vendors/imx/imx-sm-misc.c    |  16 +-
 drivers/gpio/gpio-davinci.c                        |  12 +-
 drivers/gpio/gpio-ljca.c                           |  11 +-
 drivers/gpio/gpio-mvebu.c                          |  24 +-
 drivers/gpio/gpio-virtio.c                         |  13 +-
 drivers/gpio/gpiolib.c                             |  53 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c   |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c            |  33 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |   7 +-
 drivers/gpu/drm/amd/amdgpu/soc21.c                 |   3 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  20 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   5 +
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  32 ++
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  65 ++-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |   2 +
 .../drm/amd/display/modules/freesync/freesync.c    |  12 +-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    |  14 +-
 drivers/gpu/drm/ast/ast_mode.c                     |  11 +-
 drivers/gpu/drm/gud/gud_drv.c                      |  13 +-
 drivers/gpu/drm/i915/display/intel_ddi.c           |   4 +-
 drivers/gpu/drm/i915/i915_vma.c                    |   2 +-
 drivers/gpu/drm/i915/i915_vma_types.h              |   3 +
 drivers/gpu/drm/imagination/pvr_queue.c            |   3 +-
 drivers/gpu/drm/meson/meson_encoder_dsi.c          |   2 +-
 drivers/gpu/drm/msm/msm_drv.c                      |   3 +-
 drivers/gpu/drm/nouveau/nouveau_display.c          |  11 +-
 drivers/gpu/drm/nouveau/nouveau_sched.c            |   6 +-
 drivers/gpu/drm/radeon/radeon_atombios.c           |  22 +-
 drivers/gpu/drm/radeon/radeon_atpx_handler.c       |  13 +-
 drivers/gpu/drm/vc4/vc4_bo.c                       |  43 +-
 drivers/gpu/drm/vc4/vc4_drv.h                      |  15 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |  20 +-
 drivers/gpu/drm/vc4/vc4_v3d.c                      |   7 +-
 drivers/gpu/drm/vc4/vc4_validate.c                 |  15 +-
 drivers/gpu/drm/vc4/vc4_validate_shaders.c         |   7 +-
 drivers/gpu/drm/virtio/virtgpu_drv.c               |   9 +
 drivers/gpu/drm/vmwgfx/vmwgfx_bo.c                 |   3 +
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            | 200 ++++++++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |  11 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c      |  55 ++-
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   5 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                |  21 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c           |   1 +
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c            |  28 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h         |  13 +-
 drivers/hid/hid-letsketch.c                        |  21 +-
 drivers/hid/hid-magicmouse.c                       |   2 +-
 drivers/hid/hid-nintendo.c                         |   2 +-
 drivers/hid/hid-sensor-custom.c                    | 125 +++--
 drivers/hid/hid-sensor-hub.c                       |  27 +-
 drivers/hid/hid-vivaldi-common.c                   |  91 ++--
 drivers/hwmon/ads7871.c                            |   4 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   9 +
 drivers/hwmon/nct6775-core.c                       |  16 +-
 drivers/hwmon/sht3x.c                              |   4 +-
 drivers/hwmon/w83791d.c                            |   4 +-
 drivers/hwmon/w83792d.c                            |   4 +-
 drivers/iio/adc/ad7923.c                           |   1 +
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |   2 +-
 .../iio/common/hid-sensors/hid-sensor-attributes.c |   2 +-
 .../iio/common/inv_sensors/inv_sensors_timestamp.c | 134 +++--
 drivers/iio/common/ms_sensors/ms_sensors_i2c.c     |   2 +-
 drivers/iio/common/scmi_sensors/scmi_iio.c         |  27 +-
 drivers/iio/humidity/hid-sensor-humidity.c         |  14 +-
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c         |  80 ++-
 drivers/iio/light/apds9306.c                       |  19 +-
 drivers/iio/proximity/hx9023s.c                    |  16 +-
 drivers/iio/proximity/sx9360.c                     |  29 +-
 drivers/iio/proximity/sx9500.c                     |   6 +
 drivers/iio/temperature/hid-sensor-temperature.c   |  14 +-
 drivers/infiniband/hw/mlx5/devx.c                  |   6 +-
 drivers/infiniband/hw/mlx5/main.c                  |   3 +-
 drivers/infiniband/sw/siw/siw.h                    |   1 +
 drivers/infiniband/sw/siw/siw_mem.c                |   2 +-
 drivers/infiniband/ulp/rtrs/rtrs-clt.c             |   8 +-
 drivers/infiniband/ulp/srpt/ib_srpt.c              |  21 +-
 drivers/infiniband/ulp/srpt/ib_srpt.h              |   4 +-
 drivers/input/joystick/xpad.c                      |   1 +
 drivers/input/misc/da7280.c                        |   1 -
 drivers/input/mouse/cyapa.c                        |   4 +-
 drivers/input/mouse/trackpoint.c                   |   2 +
 drivers/input/mouse/trackpoint.h                   |   1 +
 drivers/input/touchscreen/goodix_fwupload.c        |   4 +-
 drivers/irqchip/irq-gic-v4.c                       |  39 +-
 drivers/md/dm-cache-target.c                       |  14 +-
 drivers/md/dm-ioctl.c                              |   2 +-
 drivers/md/dm-table.c                              | 146 +++---
 drivers/md/dm-zone.c                               |   2 +
 drivers/md/dm.c                                    |   6 +-
 drivers/md/dm.h                                    |  18 +-
 drivers/memory/tegra/tegra186.c                    |   1 +
 drivers/memory/tegra/tegra210-emc-core.c           |  16 +-
 drivers/mmc/host/jz4740_mmc.c                      |   5 +-
 drivers/mmc/host/omap.c                            |   4 +-
 drivers/mmc/host/sunxi-mmc.c                       |  36 +-
 drivers/mtd/mtdcore.c                              |   1 +
 drivers/net/dsa/b53/b53_common.c                   | 205 ++++++--
 drivers/net/dsa/b53/b53_priv.h                     |   4 +
 drivers/net/dsa/b53/b53_regs.h                     |   1 +
 drivers/net/dsa/b53/b53_srab.c                     |   2 +-
 drivers/net/dsa/bcm_sf2.c                          |   4 +
 drivers/net/dsa/ocelot/felix.c                     |  13 +-
 drivers/net/ethernet/broadcom/asp2/bcmasp.c        |   2 +-
 drivers/net/ethernet/broadcom/bcm4908_enet.c       | 143 ++++--
 drivers/net/ethernet/broadcom/bcmsysport.c         |  20 +-
 drivers/net/ethernet/broadcom/genet/bcmgenet.c     |  21 +-
 drivers/net/ethernet/broadcom/tg3.c                |  43 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c |   4 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   |  28 +-
 drivers/net/ethernet/freescale/gianfar.c           |   1 +
 drivers/net/ethernet/google/gve/gve.h              |   5 +
 drivers/net/ethernet/google/gve/gve_adminq.c       |   4 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  22 +-
 drivers/net/ethernet/intel/e1000/e1000_main.c      |   3 +-
 drivers/net/ethernet/intel/iavf/iavf_adminq.c      |   1 +
 drivers/net/ethernet/intel/ice/devlink/devlink.c   |   2 +-
 drivers/net/ethernet/intel/ice/ice_tc_lib.c        |   3 +-
 .../net/ethernet/marvell/prestera/prestera_main.c  |  17 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |   5 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c  |   3 +-
 .../mellanox/mlx5/core/steering/dr_icm_pool.c      |  32 +-
 drivers/net/ethernet/microchip/encx24j600.c        |   3 +-
 drivers/net/ethernet/qualcomm/qca_spi.c            |   4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c     |   8 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  14 +-
 drivers/net/hamradio/mkiss.c                       |   8 +
 drivers/net/tun.c                                  |  70 ++-
 drivers/net/usb/smsc75xx.c                         |   8 +
 drivers/net/wireless/ath/ath10k/core.c             |   1 -
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 -
 drivers/net/wireless/realtek/rtw89/core.c          |  12 -
 drivers/net/wireless/virtual/mac80211_hwsim.c      |   2 +-
 drivers/nvme/common/auth.c                         |   6 +-
 drivers/nvme/host/core.c                           |   9 +
 drivers/nvme/host/multipath.c                      |   7 +
 drivers/nvme/host/sysfs.c                          |   3 +
 drivers/nvme/host/tcp.c                            | 172 +++++--
 drivers/nvme/target/fc.c                           |  13 +-
 drivers/nvme/target/io-cmd-file.c                  |  47 +-
 drivers/nvme/target/loop.c                         |   1 +
 drivers/nvme/target/tcp.c                          |  42 +-
 drivers/nvme/target/zns.c                          |   3 +-
 drivers/phy/ingenic/phy-ingenic-usb.c              |   1 -
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c     |   9 +-
 drivers/phy/ti/phy-ti-pipe3.c                      |  63 ++-
 drivers/reset/reset-scmi.c                         |   1 +
 drivers/s390/block/dasd.c                          |   5 +-
 drivers/s390/block/dasd_alias.c                    |   2 +-
 drivers/s390/block/dasd_eckd.c                     |  66 +--
 drivers/s390/block/dasd_int.h                      |  17 +-
 drivers/s390/block/dcssblk.c                       |   3 +-
 drivers/scsi/ch.c                                  |   6 +-
 drivers/scsi/device_handler/scsi_dh_rdac.c         |   6 +-
 drivers/scsi/lpfc/lpfc_els.c                       |  29 +-
 drivers/scsi/lpfc/lpfc_hbadisc.c                   |  11 +-
 drivers/scsi/mpi3mr/mpi3mr.h                       |   1 +
 drivers/scsi/mpi3mr/mpi3mr_fw.c                    |  18 +
 drivers/scsi/pm8001/pm8001_defs.h                  |   1 +
 drivers/scsi/pm8001/pm8001_init.c                  |  15 +-
 drivers/scsi/pm8001/pm80xx_hwi.c                   |  13 +-
 drivers/scsi/sd_zbc.c                              |   9 +-
 drivers/soundwire/qcom.c                           |   2 +
 drivers/spi/spi-tegra210-quad.c                    |  31 +-
 drivers/spi/spi.c                                  |   4 -
 drivers/target/iscsi/iscsi_target.c                |  22 +-
 drivers/target/iscsi/iscsi_target_nego.c           |   6 +-
 drivers/target/target_core_alua.c                  |   7 +
 drivers/target/target_core_configfs.c              |  16 +-
 drivers/tty/serial/serial_core.c                   |  25 +-
 drivers/tty/serial/serial_port.c                   |   4 +-
 drivers/ufs/core/ufs_bsg.c                         |   4 +-
 drivers/ufs/core/ufshcd-priv.h                     |   5 +
 drivers/ufs/core/ufshcd.c                          |   7 +-
 drivers/ufs/host/ufs-mediatek.c                    |  10 +
 drivers/usb/cdns3/cdns3-gadget.c                   |   6 +-
 drivers/usb/dwc3/dwc3-xilinx.c                     | 166 ++++---
 drivers/usb/gadget/function/f_hid.c                |  41 +-
 drivers/usb/gadget/function/f_uac1_legacy.c        |   8 +-
 drivers/usb/gadget/function/u_uac1_legacy.c        |  17 +-
 drivers/usb/typec/ucsi/ucsi.h                      |   1 +
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  34 ++
 drivers/vhost/net.c                                |   2 +-
 drivers/video/console/vgacon.c                     |   2 +
 drivers/video/fbdev/aty/radeon_base.c              |   3 +
 drivers/video/fbdev/fm2fb.c                        |   2 +-
 drivers/video/fbdev/macmodes.c                     |   2 +-
 drivers/video/fbdev/smscufx.c                      |  26 +-
 drivers/video/fbdev/sstfb.c                        |   3 +
 drivers/video/fbdev/valkyriefb.c                   |   3 +-
 drivers/video/fbdev/vfb.c                          |  18 +-
 drivers/virtio/virtio.c                            |  41 +-
 drivers/virtio/virtio_balloon.c                    |  34 +-
 drivers/w1/slaves/w1_therm.c                       |   8 +
 drivers/watchdog/npcm_wdt.c                        |  35 +-
 drivers/watchdog/rzg2l_wdt.c                       |   4 +-
 drivers/watchdog/rzv2h_wdt.c                       |   4 +-
 fs/btrfs/btrfs_inode.h                             |   6 +
 fs/btrfs/delayed-inode.c                           |  28 +-
 fs/btrfs/direct-io.c                               |  22 +-
 fs/btrfs/fiemap.c                                  |   2 +
 fs/btrfs/file.c                                    |   7 +-
 fs/btrfs/reflink.c                                 |  91 ++--
 fs/btrfs/send.c                                    |  98 +++-
 fs/btrfs/volumes.c                                 |   9 +-
 fs/crypto/keysetup.c                               |  14 +-
 fs/direct-io.c                                     |  15 +-
 fs/ext4/inline.c                                   |   6 +
 fs/ext4/xattr.c                                    |  12 +
 fs/fuse/dev.c                                      |   5 +-
 fs/fuse/readdir.c                                  |  22 +-
 fs/fuse/virtio_fs.c                                |   9 +-
 fs/fuse/xattr.c                                    |   2 +-
 fs/jbd2/journal.c                                  |   3 +
 fs/nfs/flexfilelayout/flexfilelayout.c             |  11 +
 fs/nfs/flexfilelayout/flexfilelayout.h             |   1 +
 fs/ocfs2/alloc.c                                   |   2 +-
 fs/ocfs2/dlmfs/userdlm.c                           |  12 +-
 fs/ocfs2/dlmglue.c                                 |  19 +-
 fs/ocfs2/inode.c                                   |  17 +-
 fs/ocfs2/journal.c                                 |  30 +-
 fs/ocfs2/journal.h                                 |  17 +-
 fs/ocfs2/mmap.c                                    |  12 +-
 fs/ocfs2/ocfs2.h                                   |   1 +
 fs/ocfs2/super.c                                   |   1 +
 fs/overlayfs/copy_up.c                             |   2 +-
 fs/overlayfs/dir.c                                 |  22 +-
 fs/overlayfs/file.c                                |  14 +-
 fs/overlayfs/inode.c                               |  20 +-
 fs/overlayfs/namei.c                               | 390 ++++++++-------
 fs/overlayfs/overlayfs.h                           |   1 +
 fs/overlayfs/readdir.c                             |   8 +-
 fs/overlayfs/util.c                                |   9 +-
 fs/overlayfs/xattrs.c                              |   9 +-
 fs/pidfs.c                                         |   8 +
 fs/smb/client/cifsacl.c                            |  12 +-
 fs/smb/client/cifsacl.h                            |  14 -
 fs/smb/client/cifsglob.h                           |   2 +
 fs/smb/client/file.c                               |  54 +-
 fs/smb/client/netmisc.c                            |   3 +-
 fs/smb/client/readdir.c                            |   3 +-
 fs/smb/client/smb2pdu.c                            |  28 +-
 fs/smb/server/smb2pdu.c                            |  82 +++-
 fs/smb/server/smb_common.c                         |  34 +-
 fs/smb/server/smb_common.h                         |   5 +
 fs/smb/server/smbacl.c                             |   9 +-
 fs/smb/server/vfs.c                                |   4 +
 fs/smb/server/vfs_cache.h                          |   2 +
 fs/xfs/xfs_bmap_util.c                             |  11 +-
 fs/xfs/xfs_rtalloc.c                               |   6 +-
 fs/zonefs/file.c                                   |   9 +-
 include/asm-generic/tlb.h                          |   6 +-
 include/linux/arm-smccc.h                          |   7 +
 include/linux/blkdev.h                             |   2 +-
 include/linux/bpf.h                                |  31 +-
 include/linux/cpufreq.h                            |   9 +
 include/linux/device.h                             |  22 -
 include/linux/device/devres.h                      |  41 ++
 include/linux/filter.h                             |  14 +-
 include/linux/firmware/imx/sm.h                    |   6 +
 include/linux/iio/common/inv_sensors_timestamp.h   |  43 +-
 include/linux/jump_label.h                         |   3 +
 include/linux/key.h                                |   4 +-
 include/linux/mm.h                                 |  91 +++-
 include/linux/net.h                                |   2 +-
 include/linux/netfilter.h                          |  11 -
 include/linux/nsc_gpio.h                           |   2 +-
 include/linux/pagemap.h                            |  66 ++-
 include/linux/perf_event.h                         |   1 +
 include/linux/sched.h                              |   1 +
 include/linux/skbuff.h                             |   2 +
 include/linux/tcp.h                                |   9 +-
 include/linux/virtio.h                             |   4 +
 include/net/ax25.h                                 |   1 +
 include/net/bluetooth/hci_core.h                   |  10 +-
 include/net/bluetooth/l2cap.h                      |   1 +
 include/net/codel.h                                |   5 +
 include/net/codel_impl.h                           |  16 +-
 include/net/dropreason-core.h                      |   6 +
 include/net/dst.h                                  |   3 +-
 include/net/gro.h                                  |  10 +
 include/net/inet_hashtables.h                      |   2 +
 include/net/ip_vs.h                                |   2 +-
 include/net/net_debug.h                            |   4 +-
 include/net/net_namespace.h                        |   1 +
 include/net/netfilter/nf_queue.h                   |   1 +
 include/net/netrom.h                               |   1 +
 include/net/request_sock.h                         |  12 +-
 include/net/rose.h                                 |   1 +
 include/net/tls.h                                  |   2 +
 include/scsi/scsi_proto.h                          |   3 +
 kernel/bpf/btf.c                                   |  26 +-
 kernel/bpf/cgroup.c                                |   4 +
 kernel/bpf/core.c                                  |  12 +-
 kernel/bpf/helpers.c                               |  41 +-
 kernel/bpf/inode.c                                 |   5 +-
 kernel/bpf/syscall.c                               |  33 +-
 kernel/bpf/verifier.c                              |  28 +-
 kernel/cgroup/cpuset.c                             |  19 +-
 kernel/dma/coherent.c                              |  11 +-
 kernel/dma/swiotlb.c                               |  20 +-
 kernel/events/core.c                               |  44 +-
 kernel/kprobes.c                                   | 545 ++++++++++-----------
 kernel/rcu/tree_nocb.h                             |   6 +-
 kernel/sched/core.c                                |   9 +-
 kernel/sched/core_sched.c                          |   3 +-
 kernel/sched/ext.c                                 | 135 ++---
 kernel/sched/sched.h                               |  26 +-
 kernel/trace/bpf_trace.c                           |   4 +
 kernel/trace/trace.c                               |   8 +-
 kernel/trace/trace.h                               |   2 +
 kernel/trace/trace_events_filter.c                 |  81 ++-
 kernel/trace/trace_events_hist.c                   |  25 +-
 kernel/trace/trace_events_trigger.c                |   2 +
 kernel/trace/trace_events_user.c                   |  12 +
 kernel/trace/trace_osnoise.c                       |   8 +
 kernel/trace/trace_probe.c                         |  67 ++-
 kernel/trace/trace_recursion_record.c              |  17 +-
 kernel/trace/trace_uprobe.c                        |  56 ++-
 kernel/workqueue.c                                 |   9 +
 lib/errseq.c                                       |  42 +-
 lib/maple_tree.c                                   | 120 ++++-
 lib/test_xarray.c                                  |  70 +++
 lib/xarray.c                                       |   8 +-
 mm/damon/core.c                                    |   5 +-
 mm/damon/tests/sysfs-kunit.h                       |   9 +
 mm/filemap.c                                       |  36 +-
 mm/gup.c                                           |  32 +-
 mm/huge_memory.c                                   |  10 +
 mm/hugetlb.c                                       |  13 +-
 mm/hugetlb_vmemmap.c                               |  36 +-
 mm/internal.h                                      |  23 +-
 mm/khugepaged.c                                    |   6 +
 mm/memory.c                                        |  39 +-
 mm/migrate.c                                       |  15 +
 mm/mmu_gather.c                                    |  10 +-
 mm/mmzone.c                                        |   9 +-
 mm/page_alloc.c                                    | 212 ++++++--
 mm/shmem.c                                         |   7 +-
 mm/userfaultfd.c                                   |   4 +
 mm/util.c                                          |  26 +
 net/ax25/af_ax25.c                                 |   9 +
 net/ax25/ax25_std_timer.c                          |  11 +-
 net/ax25/ax25_subr.c                               |  27 +
 net/bluetooth/hci_conn.c                           | 129 ++++-
 net/bluetooth/hci_core.c                           |  96 +++-
 net/bluetooth/hci_event.c                          |  82 ++--
 net/bluetooth/hci_sync.c                           |  31 +-
 net/bluetooth/l2cap_core.c                         |  95 ++--
 net/bluetooth/mgmt.c                               | 337 ++++++++++---
 net/bluetooth/mgmt_config.c                        |  10 +-
 net/bluetooth/mgmt_util.c                          |  23 +-
 net/bluetooth/msft.c                               | 118 +++--
 net/bluetooth/smp.c                                |  37 +-
 net/bridge/br_input.c                              |  18 +-
 net/core/dev.c                                     |  42 +-
 net/core/filter.c                                  |  23 +-
 net/core/gro.c                                     |  20 +-
 net/core/skbuff.c                                  |  34 +-
 net/core/skmsg.c                                   |   4 +-
 net/core/sock.c                                    |   4 +-
 net/core/sock_reuseport.c                          |  16 +-
 net/ieee802154/socket.c                            |   4 +
 net/ipv4/af_inet.c                                 |   5 +-
 net/ipv4/esp4_offload.c                            |   1 +
 net/ipv4/inet_connection_sock.c                    |  31 +-
 net/ipv4/ip_fragment.c                             |   2 +
 net/ipv4/ip_input.c                                |   6 +
 net/ipv4/netfilter/ip_tables.c                     |   2 +-
 net/ipv4/netfilter/nf_dup_ipv4.c                   |   6 +-
 net/ipv4/tcp.c                                     |   1 +
 net/ipv4/tcp_fastopen.c                            |   1 +
 net/ipv4/tcp_input.c                               |   6 +-
 net/ipv4/tcp_ipv4.c                                |   2 +
 net/ipv4/udp_offload.c                             |   1 +
 net/ipv6/af_inet6.c                                |   8 +-
 net/ipv6/calipso.c                                 |   5 +-
 net/ipv6/esp6_offload.c                            |   1 +
 net/ipv6/ip6_fib.c                                 |  16 +-
 net/ipv6/ip6_input.c                               |   4 +
 net/ipv6/ip6mr.c                                   |   2 +-
 net/ipv6/ipv6_sockglue.c                           |  95 ----
 net/ipv6/mcast.c                                   |  10 +-
 net/ipv6/mcast_snoop.c                             |   3 +-
 net/ipv6/netfilter/ip6_tables.c                    |   2 +-
 net/ipv6/netfilter/nf_dup_ipv6.c                   |   6 +-
 net/ipv6/route.c                                   |  56 +--
 net/ipv6/udp.c                                     |   7 +-
 net/mac80211/mlme.c                                |  25 +-
 net/mac802154/llsec.c                              |   2 +
 net/mptcp/protocol.c                               |   3 +-
 net/netfilter/core.c                               |   3 -
 net/netfilter/ipvs/ip_vs_conn.c                    |   4 +-
 net/netfilter/ipvs/ip_vs_ctl.c                     |  30 +-
 net/netfilter/ipvs/ip_vs_ftp.c                     |  20 +-
 net/netfilter/ipvs/ip_vs_lblc.c                    |   8 +-
 net/netfilter/ipvs/ip_vs_lblcr.c                   |  13 +-
 net/netfilter/ipvs/ip_vs_sync.c                    |  42 +-
 net/netfilter/nf_queue.c                           |   1 +
 net/netfilter/nfnetlink_queue.c                    |  17 +-
 net/netrom/af_netrom.c                             |   7 +
 net/netrom/nr_in.c                                 | 107 ++--
 net/netrom/nr_out.c                                |  10 +
 net/netrom/nr_timer.c                              |   9 +-
 net/openvswitch/flow.c                             |   3 +-
 net/qrtr/ns.c                                      |  21 +-
 net/rose/af_rose.c                                 |   5 +
 net/rose/rose_in.c                                 |  16 +-
 net/rose/rose_out.c                                |  21 +
 net/rose/rose_timer.c                              |  10 +-
 net/sctp/ipv6.c                                    |   5 +-
 net/sctp/socket.c                                  |  12 +-
 net/smc/af_smc.c                                   |  11 +-
 net/smc/smc_core.c                                 |  78 ++-
 net/smc/smc_core.h                                 |   6 +-
 net/socket.c                                       |   6 +-
 net/sunrpc/xprtrdma/frwr_ops.c                     |  89 ++--
 net/sunrpc/xprtrdma/transport.c                    |   2 +
 net/sunrpc/xprtrdma/verbs.c                        |  16 +-
 net/sunrpc/xprtrdma/xprt_rdma.h                    |  10 +-
 net/tls/tls_device.c                               |  10 +-
 net/vmw_vsock/af_vsock.c                           |   1 +
 net/xdp/xsk.c                                      |  15 +-
 net/xfrm/xfrm_interface_core.c                     |   8 +
 net/xfrm/xfrm_output.c                             |  20 +-
 security/keys/big_key.c                            |  16 +-
 security/keys/key.c                                |   4 +
 security/keys/keyctl_pkey.c                        | 124 +++--
 security/keys/trusted-keys/trusted_core.c          |  15 +-
 security/selinux/hooks.c                           |   5 +-
 sound/core/oss/pcm_oss.c                           |   4 +-
 sound/core/pcm_native.c                            |  63 ++-
 sound/core/sound_oss.c                             |  35 +-
 sound/firewire/fcp.c                               |   5 +-
 sound/firewire/fireworks/fireworks_transaction.c   |   4 +-
 sound/pci/hda/hda_intel.c                          |   5 +-
 sound/pci/hda/hda_sysfs.c                          |   5 +-
 sound/pci/hda/patch_realtek.c                      |   1 -
 sound/soc/codecs/wm8962.c                          |   2 +-
 sound/soc/fsl/fsl_asrc.c                           |  22 +
 sound/soc/fsl/fsl_easrc.c                          |  10 +
 sound/soc/qcom/qdsp6/q6apm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6asm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c          |  14 +-
 sound/soc/qcom/qdsp6/topology.c                    |   4 +-
 sound/soc/sof/control.c                            |   5 +
 sound/soc/sof/intel/lnl.c                          |  17 +-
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
 tools/testing/selftests/cgroup/test_cpuset_prs.sh  |   7 +
 .../selftests/drivers/s390x/uvdevice/Makefile      |  19 +-
 tools/testing/selftests/landlock/fs_test.c         |  54 ++
 tools/testing/selftests/net/reuseport_bpf_numa.c   |   1 +
 518 files changed, 7652 insertions(+), 3223 deletions(-)


