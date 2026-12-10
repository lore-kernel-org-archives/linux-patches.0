Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910102;
	b=dNdQ0GE+DJUMD9zjSsfEX7RQS5RfCUZbX19Y4n4aKyObzynSfYCG7vBvbvbKoYx+magL
	 bkl4b5atlRg+latHOsuF1U0Ziha++FRjZN/M3u4XiYfdQVWNtL/yT5k2ixnHD7QMQ2Zf7
	 eR/ROAnxw5sUTQi9qD2UBoKrmGOz8R7gOVeumcCIbgyuOkppasOroJh/rpWE8msRUhROt
	 KCU73hSNVpEKDTRLOLxHNp58pPsZJt+ET8Hm1rlVHomBZlEjlvm9z6VfACA5ARbOp+6Pt
	 h7d6Sy+Rb8zgRbCCSqNAijYBiTZcWPiv/rJYTVV3Ig0DjgsdTCsqqH2V6/zTcj0NqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=QSwWGQAfBjJgk7Tw99WCieqjYDeP1By4jrrYrzUffPM=;
	b=iNDLN+KQQ5Uz1sMVHEnUGAS0ljmYfymTGprC67XbIYWLK5ahyz2jnwAt8jDfgL60trs6
	 qm9KP7f+EFGfLfOZRMoa9lFQJmm/X2ZXIe0cX6cuI3d3usEzGM4tHhYgZh8hj3WxYpBTE
	 XaFWFsLvamhabWU3WZduJ2pZqqi1sPnqYpWkT+P57q0vPInE0yN/qd5Q8eHhK8Ry0lSjS
	 foZyBSC0iLx2IhH1/u878emE0I9k01yHlIzWnX0ZRuj/gwJ7YDLkC+RFnGxNlmwLRXD3m
	 QJcSr90P3k0hyqiU3ZxbWQ8r9rQU83Fq+8whthiAF4XMNPKy0fCyBnMAUFArwpf1yYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LjFtIMoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5646606A33C;
	Thu, 10 Dec 2026 13:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LjFtIMoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4291F00936;
	Thu, 10 Dec 2026 13:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910102;
	bh=QSwWGQAfBjJgk7Tw99WCieqjYDeP1By4jrrYrzUffPM=;
	h=From:To:Cc:Subject:Date;
	b=LjFtIMoefQi0WG1T12gFuwDskSAi2QYrTXmU498LPI91Wt9VeCe8exLEjNASrgvQ8
	 iZ9XbJhcLFKlQ2NRE2gsFeXcaAsuNoTXKW0+JM8Xy1egHkOLjj/VF18BnvJ0tOfDfv
	 Z6MQzytTi36Eu3fvBps/G8X9R6W75ePdIJHd3A4s=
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
Subject: [PATCH 6.6 000/502] 6.6.165-rc1 review
Date: Thu, 10 Dec 2026 14:32:28 +0100
Message-ID: <20261210134023.102649807@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.6.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.6.165-rc1
X-KernelTest-Deadline: 2026-12-12T13:40+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.6.165 release.
There are 502 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sat, 12 Dec 2026 13:39:27 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.6.165-rc1

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Revert "USB: cdc-acm: refuse writes after disconnect"

Josef Bacik <josef@toxicpanda.com>
    usb: typec: anx7411: zero on-stack alt mode descriptors

Josef Bacik <josef@toxicpanda.com>
    usb: renesas_usbhs: link URBs with interrupts disabled

Josef Bacik <josef@toxicpanda.com>
    usb: isp1760: wait for the TT clear in endpoint_disable

Josef Bacik <josef@toxicpanda.com>
    usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock

Josef Bacik <josef@toxicpanda.com>
    usb: gadget: snps_udc_plat: lock out the interrupt

Josef Bacik <josef@toxicpanda.com>
    usb: gadget: bdc: the resume callback is optional

Myeonghun Pak <mhun512@gmail.com>
    usb: dwc3-am62: shut down refclk on remove

Josef Bacik <josef@toxicpanda.com>
    usb: dwc2: wait for the TT clear in endpoint_disable

Fabrice Gasnier <fabrice.gasnier@foss.st.com>
    usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundary

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    usb-storage: onetouch: Fix potential use-after-free on input failure

Hongyu Xie <xiehongyu1@kylinos.cn>
    usb-storage: ene_ub6250: don't let the card-type probe hang forever

Hongyu Xie <xiehongyu1@kylinos.cn>
    usb-storage: add usb_stor_bulk_transfer_buf_timeout()

Xu Yang <xu.yang_2@nxp.com>
    usb: cdns3: imx: fix kernel panic on remove due to kfree of static platform_data

Rafael Alejandro Diaz Cruz <rafad900@gmail.com>
    USB: gadget: Fix UAF in gadgetfs_fill_super()

Vasileios Almpanis <vasilisalmpanis@gmail.com>
    usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Kuen-Han Tsai <khtsai@google.com>
    usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Fang Xieyan <fangxy@xiaopeng.com>
    usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Kuen-Han Tsai <khtsai@google.com>
    usb: gadget: u_ether: Fix NULL pointer deref in debug logging

Yao Zi <me@ziyao.cc>
    pmdomain: rockchip: Only put clocks that have been successfully obtained

David Yang <mmyangfl@gmail.com>
    dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Matt Turner <mattst88@gmail.com>
    parisc: Let RCU watch interrupts taken from idle

David Yang <mmyangfl@gmail.com>
    watchdog: sp805: re-enable the clock in the restart handler

Lee Jones <lee@kernel.org>
    watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback

Lee Jones <lee@kernel.org>
    watchdog: npcm: Enable clock before checking running state in probe

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: use sk instead of casting msk in check_fully_established()

Quanye Yang <quanyeyang@proton.me>
    mptcp: push pending data after a sendmsg copy fault

Chris Mason <mason@kernel.org>
    mptcp: initialize drop_req in subflow_init_req()

Geliang Tang <tanggeliang@kylinos.cn>
    mptcp: fix dummy mapping of overlapping segments

Chris Mason <mason@kernel.org>
    mptcp: drain the queues of a listen() that fails

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't send a FIN before the pending data on fallback

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: do not use a raised snd_wnd for the send window

Chris Mason <mason@kernel.org>
    mptcp: clear inet_opt in the child of an IPv6 listener

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: release sock lock while waiting for data in recvmsg

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads

Shance Luo <luoshance@hygon.cn>
    x86/CPU: Fix FPDSS on Hygon

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Andrii Tereshchenko <opensource@andrii.net>
    xfrm/compat: pass on the translated length of a socket policy

Sewook Seo <sewookseo@google.com>
    xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Luxiao Xu <rakukuip@gmail.com>
    netfilter: bridge: detach conntrack template on invalid IP frames

Jaeyeong Lee <iostreampy@proton.me>
    netfilter: conntrack: prevent helper extension relocation

Yiran Qiu <eritque-arcus@ikuyo.dev>
    netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack

Chengfeng Ye <nicoyip.dev@gmail.com>
    netfilter: conntrack: wait for RCU readers before freeing the hash

Zhiling Zou <zhilinz@nebusec.ai>
    netfilter: xt_IDLETIMER: restrict to init_net

Guoshuai Yang <yangguoshuai@gmail.com>
    xfrm: esp: reset outer TCP GSO metadata on espintcp input

Chris Down <chris@chrisdown.name>
    cgroup: Fix divide error on long fractions in cgroup_parse_float()

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    usb: storage: shuttle_usbat: set the ATA sector size at device init

yong liu <pkfxxxing@gmail.com>
    scsi: target: core: Disable protection processing for zero-block transfers

David Carlier <devnexen@gmail.com>
    tracing/filters: Fix glob matching on zero size string fields

Lee Jones <lee@kernel.org>
    tracing/histograms: Reject non-string fields for synthetic string fields

Steven Rostedt <rostedt@goodmis.org>
    tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Mark Syms <mark.syms@citrix.com>
    xen-netfront: unregister the XDP rxq before destroying its page_pool

Jiwoo Kim <arpe1618@gmail.com>
    xen-netback: reset the hash configuration when the control ring goes away

Jiwoo Kim <arpe1618@gmail.com>
    xen-netback: serialise multicast filter list updates across queues

Juergen Gross <jgross@suse.com>
    xen/pciback: fix config space access validation

Juergen Gross <jgross@suse.com>
    xen/blkback: avoid freeing xenbus-device before end of use

Juergen Gross <jgross@suse.com>
    xen/events: take xenbus device reference for events

Jeff Layton <jlayton@kernel.org>
    nfsd: clear CALLBACK_RUNNING on failed delegation recall queue

Jeff Layton <jlayton@kernel.org>
    nfsd: RCU-protect cl_cb_session to fix use-after-free on session teardown

Jeff Layton <jlayton@kernel.org>
    nfsd: move cb_need_restart flag into cb_flags

Jeff Layton <jlayton@kernel.org>
    nfsd: prevent callback tasks running concurrently

Jeff Layton <jlayton@kernel.org>
    nfsd: only check RPC_SIGNALLED() when restarting rpc_task

Jeff Layton <jlayton@kernel.org>
    nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_done()

Jeff Layton <jlayton@kernel.org>
    nfsd: prepare nfsd4_cb_sequence_done() for error handling rework

Chuck Lever <chuck.lever@oracle.com>
    NFSD: Retransmit callbacks after client reconnects

Ivy Lopez <skunkolee@gmail.com>
    net: starfire: fix ioaddr sign-extension causing ioremap() failure

Pin-yen Lin <treapking@google.com>
    gve: Fix link flap after ethtool ops

Debarghya Kundu <debarghyak@google.com>
    gve: Fix backward stats when interface goes down or configuration is adjusted

Pin-yen Lin <treapking@google.com>
    gve: Fix race between stats query and queue reconfig

Linus Torvalds <torvalds@linux-foundation.org>
    Make 'cc-option' work correctly for the -Wno-xyzzy pattern

Masahiro Yamada <masahiroy@kernel.org>
    kbuild: refactor cc-option-yn, cc-disable-warning, rust-option-yn macros

Sasha Levin <sashal@kernel.org>
    Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"

Sasha Levin <sashal@kernel.org>
    Revert "ACPI: PM: Avoid initializing power management for absent devices"

Alice Mikityanska <alice@isovalent.com>
    net/ipv6: Remove HBH helpers

Alice Mikityanska <alice@isovalent.com>
    gve: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    bnxt_en: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    ice: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    net/mlx4: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    net/mlx5e: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    net/ipv6: Remove jumbo_remove step from TX path

Alice Mikityanska <alice@isovalent.com>
    net/ipv6: Drop HBH for BIG TCP on RX side

Alice Mikityanska <alice@isovalent.com>
    net/ipv6: Drop HBH for BIG TCP on TX side

Günther Noack <gnoack@google.com>
    HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Cen Zhang (Microsoft Security FORGE Labs) <blbllhy@gmail.com>
    xfrm: hold net_device reference under RCU in bundle creation

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: gadget: f_tcm: Track BOT command kref

Bartosz Golaszewski <brgl@kernel.org>
    pinctrl: provide new GPIO-to-pinctrl glue helpers

Andrey Misiurov <andrey.misyrov@gmail.com>
    Input: elan_i2c - release firmware on the too-small error path

Shung-Hsi Yu <shung-hsi.yu@suse.com>
    Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"

Zihan Xi <zihanx@nebusec.ai>
    ipvs: avoid stack overflow from recursive connection expiration

Julian Anastasov <ja@ssi.bg>
    ipvs: fix problems during connection deletion

Rongen Wang <security@nitrohex.com>
    ALSA: timer: Protect the slave instance flags with the timer lock

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Don't queue playback URBs after stop

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: sysfs: Propagate runtime PM resume errors

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: zero the entire Get Log Page transfer buffer

Mike Rapoport (Microsoft) <rppt@kernel.org>
    userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
    ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: flush pending references early before the folio limit

David Hildenbrand (Arm) <david@kernel.org>
    mm/memfd: handle GUP pins more reliably when write-sealing

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: update internal warning and bug_on code

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: fix rcu reader NULL dereference after the tree is emptied

Juan Parrado <jparrado.1817@gmail.com>
    Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30

Sergei Kuznetsov <kernel@phnx47.net>
    Input: xpad - add GameSir G7 Pro support

Rosen Penev <rosenp@gmail.com>
    hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take

Hungyu Lin <dennylin0707@gmail.com>
    fuse: clear the old EOF tail before writeback-cache writes

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Look up the async page flip fence before committing the flip

Qiang Han <qiangh@amd.com>
    drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: keep the DMA addresses of a range intact if splitting fails

Apurv Mishra <Apurv.Mishra@amd.com>
    drm/amdkfd: Don't reuse a VRAM page that is still referenced

Emily Deng <Emily.Deng@amd.com>
    drm/amdkfd: Fix partial migrate issue

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: unwind module init on failure

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: release the IMU firmware with the other GFX microcode

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Clear CFF state on flip flush

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Re-arm PSR after flush

Zizhi Wo <wozizhi@huawei.com>
    block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Peter Zijlstra <peterz@infradead.org>
    perf: Fix sigtrap for software events

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Keep the parser and sk_data_ready in sync

Alexei Starovoitov <ast@kernel.org>
    bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix slices behind the end of an XDP packet

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for the dump of all storages of sockets

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to read pinned maps with special fields

Alexei Starovoitov <ast@kernel.org>
    bpf: Limit reads of variables of the kernel

Alexei Starovoitov <ast@kernel.org>
    bpf: Give syscall programs without CAP_PERFMON the base helpers only

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the attach type when a cgroup link gets another program

Alexei Starovoitov <ast@kernel.org>
    bpf: Reserve cookie and ip in the trampoline for tail calls

Alexei Starovoitov <ast@kernel.org>
    bpf: Take the attach type of the target for tail calls of an extension

Alexei Starovoitov <ast@kernel.org>
    bpf: Check that an extension fits the hook of its target

Aristo Chen <aristo.chen@canonical.com>
    net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Jan Schär <jan@jschaer.ch>
    gpiolib: fix inverted trace values in gpiod_get_array_value()

Alexei Starovoitov <ast@kernel.org>
    bpf: Save irq flags on the stack when freeing a list head or rb root

Antonio Quartulli <antonio@mandelbit.com>
    tun: bound the NAPI receive queue

Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
    net: bcmasp: avoid refcount drain on probe

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror destination and source state tracking

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: clear stale state when creating an ARL entry

Jonas Gorski <jonas.gorski@gmail.com>
    net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision

Saurabh Sengar <ssengar@linux.microsoft.com>
    workqueue: Skip redundant unbound updates during CPU bringup

Ard Biesheuvel <ardb@kernel.org>
    efi/tpm: Allocate the event log from EFI loader data again

Ard Biesheuvel <ardb@kernel.org>
    x86/efi: Disregard the INITRD and MEMATTR config tables after kexec

Dave Young <dyoung@redhat.com>
    x86/efi: skip memattr table on kexec boot

Filipe Manana <fdmanana@suse.com>
    btrfs: fix double release of space when cloning compressed inline extent

Filipe Manana <fdmanana@suse.com>
    btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: fix UAF due to race between putting workspace and reclaim

Filipe Manana <fdmanana@suse.com>
    btrfs: fix race between concurrent sync direct IO writes

Cheng Yongkang <teel4res@gmail.com>
    btrfs: remove devid kobject when deleting a missing device

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Filipe Manana <fdmanana@suse.com>
    btrfs: send: fix missing hole punching during incremental send

Anastasia Eskova <anastasia.eskova@ibm.com>
    s390/cert_store: Allocate keyring with link restriction

Antonio Quartulli <antonio@mandelbit.com>
    tun: complete the zerocopy buffer of packets consumed by XDP

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Eric Dumazet <edumazet@kernel.org>
    net: clear skb->mac_len in skb_unset_mac_header()

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: avoid waiting for TPACKET_V3 copies at retirement

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Terrence Adams <tadamsjr@google.com>
    scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Fix remaining advertising instance UAFs

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix return code handling in invalidate_keyring_keys()

Jarkko Sakkinen <jarkko@kernel.org>
    s390/cert_store: Hold keyring->sem while reading the keyring

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()

Kyle Mahlkuch <kmahlkuc@linux.ibm.com>
    scsi: lpfc: Fix race conditions in ELS retry handling

Julian Braha <julianbraha@gmail.com>
    irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Geert Uytterhoeven <geert+renesas@glider.be>
    firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Qu Wenruo <wqu@suse.com>
    btrfs: fix the fsverity callback where unexpected range is verified

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: wake blocking lock waiters when a delegated lock is released

Qiqi Liu <liuqiqi@kylinos.cn>
    mm/page_alloc: apply per-task GFP context in bulk allocator

Brendan Jackman <jackmanb@google.com>
    mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
    mei: me: add ice lake point LP iTouch DID

Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
    dm: Reject table setup after queue or disk teardown

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't write back through O_DIRECT handles

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Force passing target frequency to driver during resume

Beata Michalska <beata.michalska@arm.com>
    arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Eric Dumazet <edumazet@kernel.org>
    net: gro: invalidate frag0 after a pull

Kyle Zeng <kylebot@openai.com>
    net: gro: avoid parsing headers from shared fragments

Mani Tofigh <mt4022@columbia.edu>
    btrfs: fix bio counter and bioc leak when async checksumming fails

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix double free and NULL deref in unregister_kretprobes()

Jaewon Jung <jaewon8868@gmail.com>
    selftests/ftrace: Add missing spaces after ! in probe syntax tests

Angel J <iamanaws@httpd.dev>
    ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Chuck Lever <cel@kernel.org>
    tls: Consume empty data records in tls_sw_splice_read()

Jakub Kicinski <kuba@kernel.org>
    tls: Break the connection after a burst of empty data records

Alexei Lazar <alazar@nvidia.com>
    net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Eric Dumazet <edumazet@kernel.org>
    tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Block E-Switch mode changes during IPsec state creation

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Block E-Switch mode changes during IPsec policy creation

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Fix ipsec core device access during profile changes

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Serialize ipsec encap reservations with eswitch operations

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Release IPsec root table reference on RX setup failure

Chris Mason <mason@kernel.org>
    net: skbuff: uncharge trimmed zerocopy frags on error

Alexander Duyck <alexanderduyck@fb.com>
    net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: remember that the server may send CB_NOTIFY_LOCK

Waiman Long <longman@redhat.com>
    cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Orgad Shaneh <orgads@gmail.com>
    net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Mehmet Fide <mehmet.fide@screeningeagle.com>
    wifi: mac80211: abort chanswitch when leaving an IBSS

Gal Pressman <gal@nvidia.com>
    net/mlx5: Bridge, fix bogus MDB offload errors

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Convert unsigned long to u64 for GC.

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: free stashed Rx frame when cleaning the ring

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: do not free in-flight frags on XDP_TX completion

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: fix leaking Rx buffers in multi-buffer path

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    i40e: xsk: fix xsk_buff_add_frag() error handling in Rx

Kyle Zeng <kylebot@openai.com>
    net: skbuff: preserve fclone lifetime when freeing stolen heads

Eric Dumazet <edumazet@kernel.org>
    tcp: rate limit receive queue collapsing

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: prevent leak of workspace below maximum level

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: don't wait for ordered extents in do_zone_finish()

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: fix possible UAF in wait_eb_writebacks()

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: only change active zone counter on successful (de)activation

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix fast-path cancellation in gpiod_get_array()

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix GPIO descriptor leak in gpiod_get_array()

Benjamin Segall <bsegall@google.com>
    perf: Fix racy update of cpc->hrtimer_interval

Nickolai Zeldovich <nickolai@csail.mit.edu>
    sched/deadline: Fix this_bw on class change of a dying task

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Andrea Parri <parri.andrea@gmail.com>
    iov_iter: take an unsigned long segment count in import_iovec()

Christian Brauner <brauner@kernel.org>
    libfs: end offset readdir at positions past DIR_OFFSET_EOD

Long Zhao <longzhao@ambarella.com>
    gpio: regmap: free the irqchip if adding the irq domain fails

Xingyuan Mo <hdthky0@gmail.com>
    netfilter: nft_set_rbtree: check catchall_sync return before queue_done

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: set XDP metadata length on the page_pool RX path

Timur Stukan <timur.stukan.linux@gmail.com>
    bonding: fix missing down path on speed/duplex failure after FAIL->UP

Shivam Madlani <shivammadlani5@gmail.com>
    ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Eric Dumazet <edumazet@kernel.org>
    tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Flush rt->from in rt6_uncached_list_flush_dev().

Jude Gyimah <jude.gyimah87@gmail.com>
    ASoC: rockchip_spdif: select REGMAP_MMIO

Jude Gyimah <jude.gyimah87@gmail.com>
    ASoC: rockchip_pdm: select REGMAP_MMIO

Jude Gyimah <jude.gyimah87@gmail.com>
    ASoC: rockchip_i2s_tdm: select REGMAP_MMIO

Jude Gyimah <jude.gyimah87@gmail.com>
    ASoC: rockchip_i2s: select REGMAP_MMIO

Josef Bacik <josef@toxicpanda.com>
    nvmet-auth: keep the old keys if the new ones fail

Josef Bacik <josef@toxicpanda.com>
    nvme-loop: delete the controller if a reset fails

Eric Dumazet <edumazet@kernel.org>
    ipmr, ip6mr: queue netlink route queries out of band

ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
    can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Yunye Zhao <yunye.zhao@linux.alibaba.com>
    virtio_blk: freeze the virtqueue layout at probe time

Avi Weiss <thnkslprpt@gmail.com>
    block: report the correct discard alignment in sysfs

Jianan Huang <jnhuang95@gmail.com>
    blk-mq: reset queue state on scheduler teardown

sungbyeongchan <tjdqudcks0424@naver.com>
    virtio_ring: use shadow flags when detaching split descriptors

Jia Jia <physicalmtea@gmail.com>
    vhost-scsi: do not count PI bytes in the data length

Mike Christie <michael.christie@oracle.com>
    vhost-scsi: Stop duplicating se_cmd fields

Mike Christie <michael.christie@oracle.com>
    vhost-scsi: Allocate T10 PI structs only when enabled

Kevin Dewald <kevin@simpleble.org>
    Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect LTK encryption with RCU

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect link keys during LTK derivation

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Copy the LE accept list under hdev->lock

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Baochen Qiang <baochen.qiang@oss.qualcomm.com>
    wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it

Jia Jia <physicalmtea@gmail.com>
    vduse: avoid infinite loop when no affinity CPU is online

Sergii Ushakov <sergiiushakov@google.com>
    virtio-blk: clamp max_segments to virtqueue ring size

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vdpa: invalidate DMA mappings before releasing memory

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: fix XDP RX buffer DMA sync length

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: fix VLAN tag stripping on short and non-linear RX frames

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: drop multi-buffer frames in XDP mode

James Hilliard <james.hilliard1@gmail.com>
    net: stmmac: take ownership of saved RX state at poll entry

Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
    ipv6: fix fib6 walker UAF on NLM_F_REPLACE

James Calligeros <jcalligeros99@gmail.com>
    ASoC: tas2770: Configure transmit clock edge when setting DAI format

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let lwt_in progs call into IPv6 when it is disabled

Alexei Starovoitov <ast@kernel.org>
    bpf: Set a dst for test runs of lwt_in progs

Alexei Starovoitov <ast@kernel.org>
    bpf: Clamp the trace length before the skip test in stackid_init()

James Hilliard <james.hilliard1@gmail.com>
    ptp: vclock: preserve missing hardware timestamps

Puranjay Mohan <puranjay@kernel.org>
    bpf: Drop percpu_counter from the htab element count

Filipe Manana <fdmanana@suse.com>
    btrfs: fix fiemap merging compressed extents

Filippo Falezza <effeffe99@gmail.com>
    wifi: ath10k: Stop unanswered temperature reads

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
    9p: fix kernel-doc warning for enum p9_session_flags

Jiayuan Chen <jiayuan.chen@linux.dev>
    bpf: Fix stale skb->csum in bpf_redirect_neigh()

Chris Mason <mason@kernel.org>
    bpf: Reject raw tracepoint links on coming modules

Andrew Stellman <astellman@stellman-greene.com>
    nvme-hwmon: clamp threshold input before Kelvin conversion

Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
    net: stmmac: Advertise TX checksum offload only when supported

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Jiri Slaby (SUSE) <jirislaby@kernel.org>
    gpio: Use dev_fwnode() where applicable across drivers

Jiri Slaby (SUSE) <jirislaby@kernel.org>
    gpio: Switch to irq_domain_create_*()

Björn Töpel <bjorn@kernel.org>
    bpf: Use the checked TCP header length in the syncookie helpers

Eric Dumazet <edumazet@google.com>
    tcp: annotate data-races around tp->rx_opt.user_mss

Geliang Tang <tanggeliang@kylinos.cn>
    tcp: add tcp_sock_set_maxseg

Ralf Lici <ralf@mandelbit.com>
    ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix spurious RST when SYN_RECV race is lost

Ilia Snezhkov <iasnezhkov@gmail.com>
    drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: dp: Unregister child devices on probe failure

Zi-Hao Huang <zi-hao.huang@mediatek.com>
    drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: read the flash back in read mode

Shay Drory <shayd@nvidia.com>
    net/mlx5e: TC, use the owner eswitch for encap neigh updates

Amir Tzin <amirtz@nvidia.com>
    net/mlx5: Fix left shift overflow calculating sf_bar_length

Jiri Pirko <jiri@resnulli.us>
    net/mlx5: Remove redundant max_sfs check and field from struct mlx5_sf_dev_table

Jiayi Zhang <zhangjiayi1014@gmail.com>
    tap: do not take consumer_lock in tap_sock_destruct()

Andrew Stellman <astellman@stellman-greene.com>
    tipc: free the tunnel packets when failover tunnelling stops early

Kyuwon Cho <kyuwoncho18@gmail.com>
    vlan: drop the promisc/allmulti references on the real device on delete

Kyuwon Cho <kyuwoncho18@gmail.com>
    xsk: keep the charged page count when pinning a umem fails

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: initialize the whole connect retry delay

Kyuwon Cho <kyuwoncho18@gmail.com>
    sctp: keep the port of a bound socket when adding an address fails

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: require a NUL-terminated media name

Ian Rogers <irogers@google.com>
    watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Ian Rogers <irogers@google.com>
    watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops

Ian Rogers <irogers@google.com>
    watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops

Fengnan Chang <changfengnan@bytedance.com>
    iomap: disable I/O polling when direct I/O must wait

Hui Peng <benquike@gmail.com>
    can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
    ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Artemii Mashanov <ralerrdirsardx@gmail.com>
    net: mlx4_en: report the actual RX classification rule count

Ian Rogers <irogers@google.com>
    watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops

Florian Westphal <fw@strlen.de>
    netfilter: synproxy: fix double tsoff application in server ACK TSecr

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    netfilter: nft_synproxy: only handle pure SYN and ACK packets

Andrew Stellman <astellman@stellman-greene.com>
    nvme-fc: initialize result on transport failure

Andrew Stellman <astellman@stellman-greene.com>
    nvme-auth: validate DH value length when reusing a group

Seiji Nishikawa <snishika@redhat.com>
    nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Bin Luo <luob87709@gmail.com>
    nvmet-fc: put queue ref after FCP IOD cleanup

Stjepan Poljak <stjepan.poljak@gmail.com>
    virtio_ring: reject a split ring size that is not a power of two again

Sihyeon Park <me@7xz.dev>
    net/ncsi: bound channel walks by a valid Channel Count

Jin Qi <jinvas@126.com>
    net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: xlp: Unregister the GPIO chip on unbind

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: loongson: Fix potential use-after-free on unbind

Eric Dumazet <edumazet@kernel.org>
    net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()

Pengcheng Yang <yangpc@wangsu.com>
    tcp: only release congestion control if it has been initialized

Aibing Chen <chenaibing@cmss.chinamobile.com>
    net/mlx5: fix a stack over-read in the QP debugfs

Qiliang Yuan <qiliang.yuan@linux.dev>
    ipv6: reject released nexthop object routes in ip6_dst_check()

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: compute the rekeying delay without wrapping

Ryan Prinz <rc4d5a@protonmail.com>
    ieee802154: 6lowpan: validate fragment offset against datagram size

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()

Ian Rogers <irogers@google.com>
    net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Christian Brauner <brauner@kernel.org>
    ext4: don't use the kiocb after a direct read was queued

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: don't release active zone reservations for conventional zones

Filipe Manana <fdmanana@suse.com>
    btrfs: tracepoints: fix wrong order when printing extent map type

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: don't treat a negative zone reservation as free zones

Qu Wenruo <wqu@suse.com>
    btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST

Qu Wenruo <wqu@suse.com>
    btrfs: fix anon_dev leak when snapshot creation races with a root read

Martin Blumenstingl <martin.blumenstingl@googlemail.com>
    pinctrl: meson: meson8: fix I2S pin group names

Aryan Arora <aryanarora.w1@gmail.com>
    mac802154: Cancel scan work synchronously during hardware teardown

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate a PA sync nobody accepts

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: SMP: Check the key size against le_min_key_size

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: RFCOMM: Close the socket before transferring its DLC

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: RFCOMM: Hold the listener across child unlink

Haoli Zhang <26031212468@stu.xidian.edu.cn>
    Bluetooth: RFCOMM: hold port reference during TTY registration

Leicheng Xie <leicheng.dev@gmail.com>
    Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_sync: Write the default page timeout to the controller

Zheng Shuhao <viennaoffh@gmail.com>
    Bluetooth: hci_sync: invoke destroy callbacks outside lock

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_sync: Don't make a periodic advertising set connectable

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Hou Tao <houtao1@huawei.com>
    nvme-pci: handle the missed doorbell write due to passthrough req

Shuai Liu <847807867@qq.com>
    mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
    virtio_balloon: drain update works on probe error paths

Denis V. Lunev <den@openvz.org>
    virtio_balloon: factor out virtballoon_quiesce()

Yaohan Li <shunsheng1218@gmail.com>
    virtio_console: defer HVC polling out of the virtqueue callback

Gu Bin <gubin@cmss.chinamobile.com>
    tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Gu Bin <gubin@cmss.chinamobile.com>
    tools/virtio/virtio-trace: fix swapped read/write label in path error

Cosmin Ratiu <cratiu@nvidia.com>
    xfrm: replay: Fix late packet handling with ESN crypto offload

Yasuaki Torimaru <yasuakitorimaru@gmail.com>
    xfrm: account XFRMA_MARK in xfrm_sa_len()

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep old state references until migration deletion completes

Kyle Zeng <kylebot@openai.com>
    xfrm: serialize SA activation with state deletion

Jiwoo Kim <arpe1618@gmail.com>
    futex: Don't check lock_ptr of an unqueued requeue-PI waiter

Matheus Barbosa <matheus.barbosa@toradex.com>
    ASoC: nau8822: reprogram PLL after it has been disabled

Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
    ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Qican Ma <goonsomeway@gmail.com>
    Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Eduard Orehov <e.orehov@ideco.ru>
    selinux: initialize sport/dport in __ad_net_init()

Josef Bacik <josef@toxicpanda.com>
    mptcp: pm: don't let listeners pin their netns

Hyunjung Ko <hj351016@gmail.com>
    l2tp: reject short IPv6 address attributes

Rishikesh Jethwani <rjethwani@purestorage.com>
    kcm: reject TLS on attached TCP sockets

Dominik Maier <dmnk@google.com>
    inet: release newly acquired port on inet_csk_listen_start() hash error

Christian Brauner <brauner@kernel.org>
    user: don't let a chrooted task join a user namespace

Fan Wu <fanwu01@zju.edu.cn>
    kernfs: recheck of->released after acquiring the active reference

Cheng Yongkang <teel4res@gmail.com>
    usbip: clear actual_length after a failed receive

Josef Bacik <josef@toxicpanda.com>
    usbip: vudc: free the unlink item if the send fails

William A. Kennington III <william@wkennington.com>
    USB: cdc-acm: refuse writes after disconnect

Daniele Palmas <dnlplm@gmail.com>
    USB: cdc-acm: add control line state quirk for Telit QCX216 modems

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when splicing pages into skbs

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: delay rmap removal on UP as well

David Hildenbrand (Arm) <david@kernel.org>
    mm/hugetlb: fix mremap() racing with page migration

Josef Bacik <josef@toxicpanda.com>
    hugetlbfs: fix unmapping folios from private VMAs

David Hildenbrand (Arm) <david@kernel.org>
    hugetlbfs: fix integer overflow in fallocate()

Chris Mason <mason@kernel.org>
    fork: clear p->mm when copy_process() fails

Jun Yang <junvyyang@tencent.com>
    net/sched: act_csum: reject over-long packets before adding the offset

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: sch_teql: unshare the header before writing and fix retry strip

Henry Martin <bsdhenrymartin@gmail.com>
    net: zero the tail of ha->addr when allocating address list entries

Jamal Hadi Salim <jhs@mojatatu.com>
    net: xfrm: interface: restore dst_orig on every xfrm interface

Suyuan Wang <stevewong@hust.edu.cn>
    net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

SeungJong Ha <engineer.jjhama@gmail.com>
    net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Kyle Zeng <kylebot@openai.com>
    net: openvswitch: make transport checksums writable

Willem de Bruijn <willemb@google.com>
    net: gso: fall back to skb_segment when fraglist cannot satisfy checksum

Willem de Bruijn <willemb@google.com>
    net: gso: cow head on tcp fraglist fallback to skb_segment

Blake Alexander <blake.alexander@airbus.com>
    net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Daniel Wade <danjwade95@gmail.com>
    net: af_key: fix use-after-free in dump_sp() on policy migrate

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    net: add __sk_net_refcnt_upgrade() with a GFP mask

Suyuan Wang <stevewong@hust.edu.cn>
    net/x25: inherit the listening socket's security label on accept

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: validate the LBA format count of a passthrough namespace

Weiming Shi <bestswngs@gmail.com>
    nvmet-tcp: reserve connect header digest and align PDUs

Guixin Liu <kanie@linux.alibaba.com>
    nvmet-fc: clear the DMA address of the fod that failed mapping

Zijie Zhao <zzjas98@gmail.com>
    ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

Elkin Cruz <elkin@google.com>
    phonet: fix use-after-free in can_respond()

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()

Suyuan Wang <stevewong@hust.edu.cn>
    tipc: restore write readiness when a socket's group goes away

Juan Agustin Niccolini <juanagusnicco@gmail.com>
    tls: set the copy cursor before cloning plaintext

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools/bootconfig: Report initrd append failures

Zhu Jun <zhujun2@cmss.chinamobile.com>
    tools/bootconfig: Reject short reads of configuration data

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Free the initrd memory used by bootconfig

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Fix xbc_node_compose_key_after() for value nodes

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Avoid out-of-bounds pointer arithmetic in xbc_snprint_cmdline_filter()

Sasha Levin <sashal@kernel.org>
    Revert "drm/vc4: Rebuild the V3D interrupt mask on every power transition"

Michael S. Tsirkin <mst@redhat.com>
    vhost: reject used ring batches larger than the ring

Ruoyu Wang <ruoyuw560@gmail.com>
    ntfs3: initialize err in attr_wof_frame_info

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: TEE: Synchronize session lifetime

Arun Iyengar <aiyengar1990@gmail.com>
    net: stmmac: drop the rest of the frame when napi_build_skb() fails

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert path_consumed to mount charset units

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: fix double conversion of DFS path in setup_dfs_ref()

Paulo Alcantara <pc@manguebit.com>
    smb: client: don't trust DFSREF_STORAGE_SERVER bit

Paulo Alcantara <pc@manguebit.com>
    smb: client: optimize referral walk on failed link targets

Eric Dumazet <edumazet@kernel.org>
    udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix false success return in process_system_preds()

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry on unmount from persistent handle reopen

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Yingjie Wang <1075151112@qq.com>
    nvme: avoid wrapping admin_timeout and io_timeout

Easwar Hariharan <eahariha@linux.microsoft.com>
    nvme: convert timeouts to secs_to_jiffies()

Umang Pokhriyal <umangpokhriyall@gmail.com>
    userfaultfd: validate the whole range before changing write protection

Marek Szyprowski <m.szyprowski@samsung.com>
    riscv: mm: reserve the DTB before scanning reserved memory

Amit Machhiwal <amachhiw@linux.ibm.com>
    ring-buffer: Do not check si_mem_available() before deferred init completes

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: reserve cursor MOBs before unpinning them

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Rebuild the V3D interrupt mask on every power transition

Filipe Manana <fdmanana@suse.com>
    btrfs: fix barrier usage in btrfs_record_root_in_trans()

0xkato <0xkkato@gmail.com>
    ntfs3: fix OOB write in attr_wof_frame_info()

Andrea Parri <parri.andrea@gmail.com>
    io_uring/cancel: arm local work wakeups only for submitter

Andrea Parri <parri.andrea@gmail.com>
    io_uring: close poll activation race when enabling rings

Oleg Nesterov <oleg@redhat.com>
    io_uring_poll: kill the no longer necessary barrier after poll_wait()

Chris Mason <mason@kernel.org>
    io_uring/net: restore the cmsg buffer on recvmsg retry

Chris Mason <mason@kernel.org>
    io_uring/cancel: always walk links under timeout_lock

Jens Axboe <axboe@kernel.dk>
    io_uring/timeout: flush timeouts outside of the timeout lock

Jens Axboe <axboe@kernel.dk>
    io_uring: make ctx->timeout_lock a raw spinlock

Chris Mason <mason@kernel.org>
    io_uring/filetable: don't install O_PATH files

Chris Mason <mason@kernel.org>
    io_uring: free the ring after a grace period

Chris Mason <mason@kernel.org>
    io_uring: free the task context after a grace period

Jens Axboe <axboe@kernel.dk>
    io_uring/tctx: add separate lock for list of tctx's in ctx

Chris Mason <mason@kernel.org>
    io_uring/net: don't copy msg_name on a recvmsg retry

Louis Thiery <thiery.louis@gmail.com>
    io_uring/net: don't charge the folio offset to truesize for managed frags

Eric Dumazet <edumazet@kernel.org>
    net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

Eric Dumazet <edumazet@kernel.org>
    ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()

Eric Dumazet <edumazet@kernel.org>
    sctp: use skb_set_transport_header_careful() in sctp_v6_err()

Kyle Zeng <kylebot@openai.com>
    batman-adv: reject unrepresentable multicast TVLV offsets

David Carlier <devnexen@gmail.com>
    tracing: Drop the synthetic event ref when clearing hist triggers

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper

Moshe Shemesh <moshe@nvidia.com>
    RDMA/mlx5: Skip vport context query on FW without ib_virt support

Paul Moses <p@1g4.org>
    perf record: Reject CPU indices equal to the mask size

Ian Rogers <irogers@google.com>
    libperf cpumap: Add for_each_cpu() that skips the "any CPU" case

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE

Vishal Moola (Oracle) <vishal.moola@gmail.com>
    mm/khugepaged: convert collapse_pte_mapped_thp() to use folios

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry and inode on unmount from late oplock break

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: fail SMB2 responses with a bad signature

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/vma: undo userfaultfd unmap preparation when unmapping fails

Marc Zyngier <maz@kernel.org>
    KVM: arm64: vgic: Linearise AP list pruning process

Raghavendra Rao Ananta <rananta@google.com>
    KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Marc Zyngier <maz@kernel.org>
    irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries

Raghavendra Rao Ananta <rananta@google.com>
    KVM: arm64: vgic-its: Bound PINTID during ITE table restore

Marc Zyngier <maz@kernel.org>
    KVM: arm64: vgic-its: Stop the VM when handling MOVALL

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: log MOB limits outside the manager spinlock

Ian Forbes <ian.forbes@broadcom.com>
    drm/vmwgfx: Standardize use of kibibytes when logging

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix use-after-free of fs->tag on device removal

Aleksandr Loktionov <aleksandr.loktionov@intel.com>
    i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Filip Balluch <fballuch@redhat.com>
    i40e: fix freeing of TX rings on RX allocation failure

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate backup buffer size in command buffer processing

Yunhui Cui <cuiyunhui@bytedance.com>
    riscv: Fix SR_SUM leakage across context switches

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Drop BO usecnt before releasing the old FB

Wentao Liang <vulab@iscas.ac.cn>
    drm/vc4: Fix firmware reference leak in vc4_hvs_bind()

Davey Hughes <davidralphhughes@gmail.com>
    drm/amd/display: Keep FreeSync flip timing across plane resets

Fei Yu <fei.yu@intel.com>
    drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

David Thompson <davthompson@nvidia.com>
    gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

Vineet Gupta <vineet.gupta@linux.dev>
    fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Yao Yiqi <yaoyiqi3@huawei.com>
    fbcon: Avoid cancel_delayed_work_sync() in atomic context

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-pool: release CMA pages on atomic_pool_expand() error path

Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
    dma-pool: fix page leak in atomic_pool_expand() cleanup

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE

Sean Christopherson <seanjc@google.com>
    KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted IRQ

Sean Christopherson <seanjc@google.com>
    x86/fpu: Ensure guest FPU is resident in hardware when updating actual XFD MSR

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

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield

Kyle Zeng <kylebot@openai.com>
    KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding

Sean Christopherson <seanjc@google.com>
    KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC

Sean Christopherson <seanjc@google.com>
    KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE

Sean Christopherson <seanjc@google.com>
    KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code

Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
    cpufreq: Skip inactive policies in cpufreq_driver_target()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Add and use cpufreq policy locking guards

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Split cpufreq_online()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Consolidate some code in cpufreq_online()

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Hold a runtime PM reference while allocating the binner BO

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Shardul Bankar <shardul.b@mpiricsoftware.com>
    wireguard: device: use exit_rtnl callback instead of manual rtnl_lock in pre_exit

Hannes Reinecke <hare@kernel.org>
    nvmet: lock config semaphore when accessing DH-HMAC-CHAP key

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Amaan Cheval <amaan.cheval@gmail.com>
    gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-auth: store the DH-CHAP key offset instead of hardcoding it

Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
    drm/amdgpu: clear the entire mapping when partially unmapping

Tyrone Wu <wudevelops@gmail.com>
    bpf: Fix unpopulated path_size when uprobe_multi fields unset

Jiri Olsa <jolsa@kernel.org>
    bpf: Add link_info support for uprobe multi link


-------------

Diffstat:

 Documentation/arch/arm64/silicon-errata.rst        |   8 +
 .../devicetree/bindings/watchdog/arm,sp805.yaml    |   1 +
 Documentation/filesystems/9p.rst                   |   2 +-
 Documentation/networking/kcm.rst                   |   3 +
 Makefile                                           |   4 +-
 arch/arm64/Kconfig                                 |  12 +-
 arch/arm64/include/asm/cputype.h                   |   4 +
 arch/arm64/kernel/cpu_errata.c                     |   8 +
 arch/arm64/kvm/vgic/vgic-its.c                     |  19 +-
 arch/arm64/kvm/vgic/vgic.c                         | 170 ++++++-----
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/riscv/kernel/entry.S                          |   4 +-
 arch/riscv/mm/init.c                               |  14 +-
 arch/s390/kernel/cert_store.c                      |  52 ++--
 arch/x86/kernel/cpu/hygon.c                        |   3 +
 arch/x86/kernel/fpu/core.c                         |  37 ++-
 arch/x86/kvm/lapic.c                               |  79 +++--
 arch/x86/kvm/mmu/mmu.c                             |  49 ++-
 arch/x86/kvm/vmx/vmx.c                             |   5 +-
 arch/x86/kvm/x86.c                                 |   2 +-
 arch/x86/kvm/xen.c                                 |   7 +-
 arch/x86/platform/efi/efi.c                        |  34 +++
 arch/x86/platform/efi/quirks.c                     |   1 +
 block/blk-mq-sched.c                               |   9 +-
 block/genhd.c                                      |   2 +-
 block/ioctl.c                                      |   4 +-
 drivers/acpi/device_pm.c                           |  73 +----
 drivers/acpi/glue.c                                |   8 +-
 drivers/acpi/scan.c                                |  40 +--
 drivers/block/virtio_blk.c                         | 105 +++++--
 drivers/block/xen-blkback/xenbus.c                 |   9 +
 drivers/char/virtio_console.c                      |   9 +-
 drivers/cpufreq/cpufreq.c                          | 150 +++++----
 drivers/firmware/arm_scmi/Kconfig                  |   2 +-
 drivers/firmware/efi/libstub/tpm.c                 |   2 +-
 drivers/gpio/gpio-brcmstb.c                        |   6 +-
 drivers/gpio/gpio-davinci.c                        |   5 +-
 drivers/gpio/gpio-em.c                             |   4 +-
 drivers/gpio/gpio-grgpio.c                         |   5 +-
 drivers/gpio/gpio-loongson.c                       |   2 +-
 drivers/gpio/gpio-lpc18xx.c                        |   8 +-
 drivers/gpio/gpio-mlxbf2.c                         |  29 +-
 drivers/gpio/gpio-mvebu.c                          |   4 +-
 drivers/gpio/gpio-mxc.c                            |   4 +-
 drivers/gpio/gpio-mxs.c                            |   4 +-
 drivers/gpio/gpio-pxa.c                            |  26 +-
 drivers/gpio/gpio-regmap.c                         |   5 +
 drivers/gpio/gpio-rockchip.c                       |   4 +-
 drivers/gpio/gpio-sa1100.c                         |   2 +-
 drivers/gpio/gpio-sodaville.c                      |   4 +-
 drivers/gpio/gpio-tb10x.c                          |   5 +-
 drivers/gpio/gpio-twl4030.c                        |   5 +-
 drivers/gpio/gpio-xlp.c                            |   2 +-
 drivers/gpio/gpiolib.c                             |  41 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   6 -
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   1 +
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  36 ++-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  58 +++-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  34 ++-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/drm_syncobj.c                      |  45 ++-
 drivers/gpu/drm/i915/display/intel_psr.c           |  42 +--
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  20 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   9 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   2 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 drivers/gpu/drm/scheduler/sched_main.c             |  10 +
 drivers/gpu/drm/vc4/vc4_crtc.c                     |  98 +++---
 drivers/gpu/drm/vc4/vc4_hvs.c                      |  12 +-
 drivers/gpu/drm/vc4/vc4_v3d.c                      |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c                |  12 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            |   8 +
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c      |  55 ++--
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   7 +
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c             |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c       |   2 +-
 drivers/hid/hid-logitech-hidpp.c                   |  15 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   6 +
 drivers/hwmon/nct6775-core.c                       |   6 +
 drivers/infiniband/hw/mlx5/main.c                  |   3 +-
 drivers/input/joystick/xpad.c                      |   4 +
 drivers/input/mouse/elan_i2c_core.c                |   3 +-
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/irqchip/irq-gic-v3-its.c                   |   3 +-
 drivers/md/dm.c                                    |   6 +-
 drivers/misc/mei/hw-me-regs.h                      |   1 +
 drivers/misc/mei/pci-me.c                          |   1 +
 drivers/mtd/nand/raw/nand_samsung.c                |   6 +-
 drivers/net/bonding/bond_main.c                    |  22 +-
 drivers/net/can/dev/netlink.c                      |   4 +-
 drivers/net/dsa/b53/b53_common.c                   | 184 ++++++++---
 drivers/net/dsa/b53/b53_priv.h                     |   4 +
 drivers/net/dsa/bcm_sf2.c                          |   4 +
 drivers/net/dsa/mv88e6xxx/chip.c                   |   2 +-
 drivers/net/dsa/ocelot/felix.c                     |  13 +-
 drivers/net/ethernet/adaptec/starfire.c            |   6 +-
 drivers/net/ethernet/broadcom/asp2/bcmasp.c        |   2 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  21 --
 .../chelsio/inline_crypto/chtls/chtls_cm.c         |   6 +-
 .../chelsio/inline_crypto/chtls/chtls_cm.h         |   2 +-
 drivers/net/ethernet/google/gve/gve.h              |   8 +-
 drivers/net/ethernet/google/gve/gve_main.c         | 143 +++++++--
 drivers/net/ethernet/google/gve/gve_rx.c           |   8 +-
 drivers/net/ethernet/google/gve/gve_rx_dqo.c       |   4 +-
 drivers/net/ethernet/google/gve/gve_tx_dqo.c       |   7 -
 drivers/net/ethernet/google/gve/gve_utils.c        |  12 +-
 drivers/net/ethernet/google/gve/gve_utils.h        |   2 +-
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c     |   9 +-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c         |  19 +-
 drivers/net/ethernet/intel/ice/ice_txrx.c          |   3 -
 drivers/net/ethernet/intel/ice/ice_xsk.c           |  32 +-
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c         |  42 +--
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/neigh.c |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   7 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   |  86 ++++--
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         |  42 +--
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  20 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |  12 +
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   3 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |  75 +----
 .../net/ethernet/mellanox/mlx5/core/esw/bridge.c   |  21 +-
 .../net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c |  10 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h  |  14 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |  42 ++-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |  17 +-
 drivers/net/ethernet/microsoft/mana/mana_bpf.c     |   9 +-
 drivers/net/ethernet/microsoft/mana/mana_en.c      |  11 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwmac1000_dma.c    |   8 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 183 ++++++-----
 drivers/net/tap.c                                  |   6 +-
 drivers/net/tun.c                                  |  52 +++-
 drivers/net/wireguard/device.c                     |  17 +-
 drivers/net/wireless/ath/ath10k/core.c             |   1 +
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 +
 drivers/net/wireless/ath/ath12k/mac.c              |  21 ++
 drivers/net/xen-netback/common.h                   |   1 +
 drivers/net/xen-netback/hash.c                     |  10 +
 drivers/net/xen-netback/interface.c                |   3 +-
 drivers/net/xen-netback/netback.c                  |  15 +-
 drivers/net/xen-netfront.c                         |   3 +
 drivers/nvme/host/auth.c                           |  13 +
 drivers/nvme/host/core.c                           |   6 +-
 drivers/nvme/host/fc.c                             |   2 +-
 drivers/nvme/host/hwmon.c                          |   2 +
 drivers/nvme/host/nvme.h                           |  13 +-
 drivers/nvme/host/pci.c                            |   8 +-
 drivers/nvme/host/tcp.c                            |  22 +-
 drivers/nvme/target/admin-cmd.c                    |  33 +-
 drivers/nvme/target/auth.c                         |  79 +++--
 drivers/nvme/target/configfs.c                     |  22 +-
 drivers/nvme/target/fc.c                           |  15 +-
 drivers/nvme/target/loop.c                         |   5 +-
 drivers/nvme/target/nvmet.h                        |   2 +
 drivers/nvme/target/passthru.c                     |   5 +
 drivers/nvme/target/tcp.c                          |  15 +-
 drivers/pinctrl/core.c                             |   2 +
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/pmdomain/rockchip/pm-domains.c             |   2 +-
 drivers/ptp/ptp_vclock.c                           |   2 +
 drivers/scsi/lpfc/lpfc_els.c                       |  29 +-
 drivers/scsi/lpfc/lpfc_hbadisc.c                   |  11 +-
 drivers/scsi/pm8001/pm8001_defs.h                  |   1 +
 drivers/scsi/pm8001/pm8001_init.c                  |  15 +-
 drivers/scsi/pm8001/pm80xx_hwi.c                   |  13 +-
 drivers/spi/spi-tegra210-quad.c                    |  13 +
 drivers/target/target_core_sbc.c                   |   6 +
 drivers/ufs/core/ufs-debugfs.c                     |   8 +-
 drivers/ufs/core/ufs-hwmon.c                       |  12 +-
 drivers/ufs/core/ufs-sysfs.c                       |  35 ++-
 drivers/ufs/core/ufs_bsg.c                         |   4 +-
 drivers/ufs/core/ufshcd-priv.h                     |   5 +
 drivers/ufs/core/ufshcd.c                          |   7 +-
 drivers/ufs/host/ufs-mediatek.c                    |  11 +-
 drivers/usb/cdns3/cdns3-imx.c                      |   8 +
 drivers/usb/class/cdc-acm.c                        |  12 +
 drivers/usb/dwc2/core.h                            |   1 +
 drivers/usb/dwc2/gadget.c                          |  17 +-
 drivers/usb/dwc2/hcd.c                             |  15 +
 drivers/usb/dwc3/dwc3-am62.c                       |   4 +-
 drivers/usb/gadget/function/f_tcm.c                |   3 +-
 drivers/usb/gadget/function/u_ether.c              |  84 +++---
 drivers/usb/gadget/legacy/inode.c                  |   1 +
 drivers/usb/gadget/udc/bdc/bdc_udc.c               |   3 +-
 drivers/usb/gadget/udc/pch_udc.c                   |  26 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   8 +-
 drivers/usb/host/oxu210hp-hcd.c                    |  23 +-
 drivers/usb/isp1760/isp1760-hcd.c                  |  11 +
 drivers/usb/renesas_usbhs/mod_host.c               |   7 +
 drivers/usb/storage/ene_ub6250.c                   | 110 ++++---
 drivers/usb/storage/onetouch.c                     |   8 +-
 drivers/usb/storage/shuttle_usbat.c                |   4 +-
 drivers/usb/storage/transport.c                    |  31 +-
 drivers/usb/storage/transport.h                    |   5 +
 drivers/usb/storage/unusual_ene_ub6250.h           |   2 +-
 drivers/usb/typec/anx7411.c                        |   2 +-
 drivers/usb/typec/class.c                          |   2 +-
 drivers/usb/usbip/vhci_rx.c                        |   1 +
 drivers/usb/usbip/vudc_tx.c                        |   2 +-
 drivers/vdpa/mlx5/net/mlx5_vnet.c                  |   3 +-
 drivers/vdpa/vdpa_sim/vdpa_sim.c                   |   3 +
 drivers/vdpa/vdpa_user/vduse_dev.c                 |  16 +-
 drivers/vhost/scsi.c                               | 112 +++----
 drivers/vhost/vdpa.c                               |  40 ++-
 drivers/vhost/vhost.c                              |   5 +
 drivers/video/fbdev/core/fbcon.c                   |  41 ++-
 drivers/video/fbdev/core/fbcon.h                   |   1 +
 drivers/virtio/virtio_balloon.c                    |  53 +++-
 drivers/virtio/virtio_ring.c                       |  12 +-
 drivers/watchdog/arm_smc_wdt.c                     |   2 +
 drivers/watchdog/ebc-c384_wdt.c                    |   1 +
 drivers/watchdog/max77620_wdt.c                    |   1 +
 drivers/watchdog/meson_gxbb_wdt.c                  |   1 +
 drivers/watchdog/npcm_wdt.c                        |  17 +-
 drivers/watchdog/sbsa_gwdt.c                       |  30 +-
 drivers/watchdog/sp805_wdt.c                       |  17 +-
 drivers/xen/events/events_base.c                   |  11 +-
 drivers/xen/xen-pciback/conf_space.c               |  15 +-
 fs/9p/v9fs.h                                       |  26 +-
 fs/btrfs/bio.c                                     |   3 +
 fs/btrfs/disk-io.c                                 |  13 +
 fs/btrfs/extent_io.c                               |  13 +-
 fs/btrfs/file.c                                    |  15 +-
 fs/btrfs/ioctl.c                                   |   8 +-
 fs/btrfs/reflink.c                                 |  15 +-
 fs/btrfs/send.c                                    |  75 ++++-
 fs/btrfs/transaction.c                             |   9 +-
 fs/btrfs/volumes.c                                 |   8 +-
 fs/btrfs/zoned.c                                   |  70 +++--
 fs/btrfs/zoned.h                                   |   6 +-
 fs/btrfs/zstd.c                                    |  11 +-
 fs/ext4/file.c                                     |   6 +-
 fs/fuse/file.c                                     |   4 +
 fs/fuse/virtio_fs.c                                |  10 +-
 fs/hugetlbfs/inode.c                               |  18 +-
 fs/iomap/direct-io.c                               |   3 +
 fs/kernfs/file.c                                   |  10 +-
 fs/libfs.c                                         |   2 +-
 fs/nfs/nfs4proc.c                                  |  21 +-
 fs/nfsd/nfs4callback.c                             | 159 ++++++----
 fs/nfsd/nfs4layouts.c                              |   7 +-
 fs/nfsd/nfs4proc.c                                 |   3 +-
 fs/nfsd/nfs4state.c                                |  20 +-
 fs/nfsd/state.h                                    |   7 +-
 fs/ntfs3/attrib.c                                  |   8 +-
 fs/ocfs2/mmap.c                                    |  12 +-
 fs/ocfs2/quota_local.c                             |  13 +-
 fs/read_write.c                                    |  10 +-
 fs/smb/client/cifsfs.c                             |   8 +-
 fs/smb/client/cifsglob.h                           |   1 +
 fs/smb/client/dfs.c                                | 168 +++++++----
 fs/smb/client/dfs.h                                |  44 ++-
 fs/smb/client/file.c                               |  29 +-
 fs/smb/client/misc.c                               |   6 +-
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/transport.c                          |   8 +
 fs/userfaultfd.c                                   |  23 ++
 include/asm-generic/tlb.h                          |  12 +-
 include/linux/bpf.h                                |   2 +
 include/linux/cpufreq.h                            |  10 +-
 include/linux/efi.h                                |   3 +
 include/linux/gpio/driver.h                        |   5 +-
 include/linux/if_vlan.h                            |   2 +
 include/linux/initrd.h                             |   2 +
 include/linux/io_uring_types.h                     |  15 +-
 include/linux/ipv6.h                               |   1 -
 include/linux/kernfs.h                             |   2 +-
 include/linux/maple_tree.h                         |  48 +--
 include/linux/mm.h                                 |   2 +
 include/linux/mroute_base.h                        |   2 +
 include/linux/nfs_fs_sb.h                          |   1 +
 include/linux/ptp_clock_kernel.h                   |   2 +-
 include/linux/skbuff.h                             |  25 ++
 include/linux/tcp.h                                |   8 +
 include/linux/uio.h                                |   8 +-
 include/linux/userfaultfd_k.h                      |   5 +
 include/net/af_unix.h                              |   6 +-
 include/net/bluetooth/hci.h                        |   2 +
 include/net/bluetooth/hci_core.h                   |   1 +
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/esp.h                                  |  51 ++++
 include/net/gro.h                                  |   6 +-
 include/net/gso.h                                  |  33 ++
 include/net/inet_common.h                          |   2 +-
 include/net/inet_connection_sock.h                 |   5 +-
 include/net/ip_vs.h                                |   1 -
 include/net/ipv6.h                                 |  77 -----
 include/net/mana/mana.h                            |   5 +-
 include/net/sock.h                                 |   1 +
 include/net/tcp.h                                  |  17 +-
 include/net/tls.h                                  |   1 +
 include/net/xfrm.h                                 |   4 +-
 include/trace/events/btrfs.h                       |   2 +-
 include/uapi/linux/bpf.h                           |  10 +
 init/initramfs.c                                   |  10 +
 init/main.c                                        |   8 +-
 io_uring/cancel.c                                  |   3 +
 io_uring/filetable.c                               |   3 +
 io_uring/io_uring.c                                |  52 ++--
 io_uring/net.c                                     |  19 +-
 io_uring/tctx.c                                    |  13 +-
 io_uring/timeout.c                                 |  87 +++---
 kernel/bpf/cgroup.c                                |  17 ++
 kernel/bpf/core.c                                  |   8 +-
 kernel/bpf/hashtab.c                               |  64 ++--
 kernel/bpf/helpers.c                               |  26 +-
 kernel/bpf/inode.c                                 |   5 +
 kernel/bpf/stackmap.c                              |  12 +-
 kernel/bpf/syscall.c                               |  23 +-
 kernel/bpf/verifier.c                              |  47 ++-
 kernel/cgroup/cgroup.c                             |  29 +-
 kernel/cgroup/cpuset.c                             |  11 +-
 kernel/dma/pool.c                                  |  11 +-
 kernel/dma/swiotlb.c                               |  15 +-
 kernel/events/core.c                               |  24 +-
 kernel/fork.c                                      |  15 +-
 kernel/futex/requeue.c                             |  11 +-
 kernel/kprobes.c                                   |   8 +-
 kernel/sched/deadline.c                            |   2 +-
 kernel/trace/bpf_trace.c                           |  74 ++++-
 kernel/trace/fgraph.c                              |  39 ++-
 kernel/trace/ring_buffer.c                         |  11 +-
 kernel/trace/trace.h                               |   2 +
 kernel/trace/trace_events_filter.c                 |  24 +-
 kernel/trace/trace_events_hist.c                   |  31 +-
 kernel/trace/trace_events_trigger.c                |   2 +
 kernel/trace/trace_recursion_record.c              |   2 +-
 kernel/user_namespace.c                            |   9 +
 kernel/workqueue.c                                 |  10 +
 lib/bootconfig.c                                   |  17 +-
 lib/iov_iter.c                                     |   6 +-
 lib/maple_tree.c                                   |  86 ++++--
 mm/hugetlb.c                                       |  21 +-
 mm/khugepaged.c                                    |  49 +--
 mm/memfd.c                                         |  12 +-
 mm/memory.c                                        |   4 +-
 mm/mmap.c                                          |  17 +-
 mm/mmu_gather.c                                    |  12 +-
 mm/page_alloc.c                                    |   9 +-
 mm/userfaultfd.c                                   |  21 +-
 net/8021q/vlan_dev.c                               |  10 +
 net/batman-adv/tvlv.c                              |   5 +-
 net/bluetooth/hci_debugfs.c                        |  32 +-
 net/bluetooth/hci_event.c                          |  33 +-
 net/bluetooth/hci_sync.c                           | 336 ++++++++++++++++-----
 net/bluetooth/l2cap_core.c                         |  16 +-
 net/bluetooth/mgmt.c                               |  74 +++--
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 ++
 net/bluetooth/rfcomm/sock.c                        |  41 +--
 net/bluetooth/rfcomm/tty.c                         |  55 ++--
 net/bluetooth/smp.c                                |  56 +++-
 net/bpf/test_run.c                                 |   3 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |  16 +-
 net/can/j1939/socket.c                             |   2 +-
 net/core/bpf_sk_storage.c                          |   4 +
 net/core/dev.c                                     |  22 +-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |  30 +-
 net/core/gro.c                                     |  23 +-
 net/core/skbuff.c                                  |  27 +-
 net/core/skmsg.c                                   |  12 +-
 net/core/sock.c                                    |   9 +-
 net/core/sock_map.c                                |   4 +-
 net/core/sock_reuseport.c                          |  12 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ipv4/af_inet.c                                 |  10 +-
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/esp4_offload.c                            |   1 +
 net/ipv4/inet_connection_sock.c                    |   7 +
 net/ipv4/ipmr.c                                    | 102 ++++---
 net/ipv4/tcp.c                                     |  43 ++-
 net/ipv4/tcp_cong.c                                |   6 +-
 net/ipv4/tcp_input.c                               |  65 ++--
 net/ipv4/tcp_ipv4.c                                |   9 +-
 net/ipv4/tcp_metrics.c                             |   8 +-
 net/ipv4/tcp_minisocks.c                           |  14 +-
 net/ipv4/tcp_offload.c                             |  10 +-
 net/ipv4/tcp_output.c                              |   6 +-
 net/ipv4/udp_offload.c                             |   6 +-
 net/ipv6/esp6.c                                    |   9 +
 net/ipv6/esp6_offload.c                            |   1 +
 net/ipv6/ip6_fib.c                                 |  50 ++-
 net/ipv6/ip6_offload.c                             |  33 +-
 net/ipv6/ip6_output.c                              |  20 +-
 net/ipv6/ip6mr.c                                   |  74 ++---
 net/ipv6/mcast_snoop.c                             |   3 +-
 net/ipv6/route.c                                   |  21 +-
 net/ipv6/tcp_ipv6.c                                |   9 +-
 net/ipv6/tcpv6_offload.c                           |  11 +-
 net/ipv6/udp.c                                     |   7 +-
 net/kcm/kcmsock.c                                  |  16 +-
 net/key/af_key.c                                   |   9 +-
 net/l2tp/l2tp_netlink.c                            |  10 +-
 net/mac80211/ibss.c                                |  10 +
 net/mac802154/main.c                               |   2 +
 net/mptcp/options.c                                |  17 +-
 net/mptcp/protocol.c                               |  17 +-
 net/mptcp/protocol.h                               |   6 +-
 net/mptcp/subflow.c                                |  30 +-
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/ipvs/ip_vs_conn.c                    | 120 ++++----
 net/netfilter/ipvs/ip_vs_sync.c                    |   2 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_extend.c                |  31 +-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  20 +-
 net/netfilter/nft_set_rbtree.c                     |   3 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/openvswitch/actions.c                          |  80 +++--
 net/openvswitch/flow.c                             |   3 +-
 net/packet/af_packet.c                             |  26 +-
 net/phonet/af_phonet.c                             |   4 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 +-
 net/sctp/ipv6.c                                    |   5 +-
 net/sctp/socket.c                                  |   5 +-
 net/tipc/crypto.c                                  |   5 +-
 net/tipc/link.c                                    |  13 +-
 net/tipc/netlink.c                                 |   3 +-
 net/tipc/socket.c                                  |  12 +-
 net/tls/tls_main.c                                 |   3 +
 net/tls/tls_sw.c                                   |  90 ++++--
 net/unix/garbage.c                                 |  10 +-
 net/vmw_vsock/vsock_bpf.c                          |  45 ++-
 net/x25/af_x25.c                                   |   1 +
 net/xdp/xdp_umem.c                                 |  22 +-
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_interface_bpf.c                      |  19 +-
 net/xfrm/xfrm_interface_core.c                     |  22 +-
 net/xfrm/xfrm_output.c                             |   5 +-
 net/xfrm/xfrm_policy.c                             |  22 +-
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              |   2 +-
 net/xfrm/xfrm_user.c                               |   5 +-
 scripts/Makefile.compiler                          |   8 +-
 security/keys/trusted-keys/trusted_tee.c           |  86 ++++--
 security/selinux/hooks.c                           |   2 +
 security/selinux/xfrm.c                            |   3 +-
 sound/core/timer.c                                 |  20 +-
 sound/pci/hda/patch_realtek.c                      |  24 +-
 sound/soc/amd/yc/acp6x-mach.c                      |   7 +
 sound/soc/codecs/nau8822.c                         |   2 +
 sound/soc/codecs/tas2770.c                         |   9 +
 sound/soc/codecs/tas2770.h                         |   5 +
 sound/soc/fsl/fsl_asrc_dma.c                       |   7 +
 sound/soc/qcom/qdsp6/audioreach.c                  |  10 +-
 sound/soc/rockchip/Kconfig                         |   4 +
 sound/usb/endpoint.c                               |   4 +-
 tools/bootconfig/main.c                            |  24 +-
 tools/include/uapi/linux/bpf.h                     |  10 +
 tools/lib/perf/include/perf/cpumap.h               |   6 +
 tools/perf/builtin-record.c                        |   8 +-
 tools/testing/radix-tree/maple.c                   |  47 ++-
 tools/testing/selftests/bpf/config                 |   1 -
 tools/testing/selftests/bpf/prog_tests/bpf_nf.c    |   7 -
 tools/testing/selftests/bpf/progs/test_bpf_nf.c    | 108 -------
 .../ftrace/test.d/dynevent/fprobe_syntax_errors.tc |   4 +-
 .../ftrace/test.d/kprobe/kprobe_syntax_errors.tc   |   2 +-
 tools/virtio/virtio-trace/trace-agent.c            |   2 +-
 tools/virtio/virtio_test.c                         |   2 +-
 virt/kvm/kvm_main.c                                |  48 ++-
 virt/kvm/kvm_mm.h                                  |   2 +
 virt/kvm/pfncache.c                                |  12 +
 477 files changed, 6069 insertions(+), 2987 deletions(-)


