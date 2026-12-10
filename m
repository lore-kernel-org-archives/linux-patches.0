Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910094;
	b=ioQ5xeE+DmwaahqqHTeO0ZBgKhX8d+XMowq0CBf9kI3stxmal4DPEoLKFjq/LVVYHbjn
	 A3OFq1m2t34HgCmd9zIINU0EfRqzaW8ikuE11gmELwPwxbcosP+u5tTONiCbmK7mwlpLe
	 6pJ2Zh3AA0G+1pQo4LDtkxgt5fbsjWgV7YBq3rITLrVSfxNA927tvMl7QR+WfFqdk5wc/
	 DlZEKpUGtT1loOVvxLxKamiZ/mLzOKI//9bf1tNwc7qz/I1MeAX58Ukk1Vooc8ZzttAcC
	 QsFPbzlJ6l2pbipGsyFlV6YIjlAGbs7QL56VdGLulCZHR72F9/4/vFICsDDgWN0Lnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=hx+SIkbG1XdK/t46i+WCTOSWjVn0G7/H68CimsG1iIk=;
	b=hQ9Qcl8OUqxlwhkU8kZYJqXX2uVjtjtj/3PwbxKgiP26pSvPHOEeBsSSFZXP6pWjRQqM
	 V1kCg9Qif45OJBZNtS0XSgsGXuCFQcIqZFvB/uNIm3mvD6mHPFzpiJF7NG2SdgSrZ6UL0
	 O6AQYkF2QGftB2fchHnT7YoeBfHYsN7PdlxwB2bhkPbywsdfn5UEkOLcjuaBtnJKDCMaC
	 MsGZhsaoiHQMeU9RElwIAdEKdwUERMHLv3xVm2gBB7Se3hcMcqfuff1z7Jqu2y83dDR4K
	 GClSk3MtLGc+1UqwDTh7Ms0xl7AQAbYz5GCDeWcWO7nKcnt3B4+/xjr7+1AQSGnsbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C9cwEoq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F77606A33E;
	Thu, 10 Dec 2026 13:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C9cwEoq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB62B1F00A07;
	Thu, 10 Dec 2026 13:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910093;
	bh=hx+SIkbG1XdK/t46i+WCTOSWjVn0G7/H68CimsG1iIk=;
	h=From:To:Cc:Subject:Date;
	b=C9cwEoq5V81p5lcywCKH9eqGa8BiwkxGtpVyB40iD8pawH9Dvn9wLJ50N0EA8RBfo
	 TEVO9ZlO7FofDMZ87LmCAVtojO1/biIld84tclxdoOyuKsDyF0JX7SHFUdOmSGuN0z
	 roOa33LiVmLgZC92lZW4ox85x4eEsSphjIcw5trY=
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
Subject: [PATCH 6.1 000/443] 6.1.195-rc1 review
Date: Thu, 10 Dec 2026 14:33:23 +0100
Message-ID: <20261210134019.829754986@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.1.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.1.195-rc1
X-KernelTest-Deadline: 2026-12-12T13:40+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.1.195 release.
There are 443 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.1.195-rc1

Douglas Anderson <dianders@chromium.org>
    drm/mediatek: dp: drm_err => dev_err in HPD path to avoid NULL ptr

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Revert "USB: cdc-acm: refuse writes after disconnect"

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

Rafael Alejandro Diaz Cruz <rafad900@gmail.com>
    USB: gadget: Fix UAF in gadgetfs_fill_super()

Vasileios Almpanis <vasilisalmpanis@gmail.com>
    usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Kuen-Han Tsai <khtsai@google.com>
    usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Fang Xieyan <fangxy@xiaopeng.com>
    usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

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

Quanye Yang <quanyeyang@proton.me>
    mptcp: push pending data after a sendmsg copy fault

Chris Mason <mason@kernel.org>
    mptcp: initialize drop_req in subflow_init_req()

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't send a FIN before the pending data on fallback

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: do not use a raised snd_wnd for the send window

Chris Mason <mason@kernel.org>
    mptcp: clear inet_opt in the child of an IPv6 listener

Shance Luo <luoshance@hygon.cn>
    x86/CPU: Fix FPDSS on Hygon

Andrii Tereshchenko <opensource@andrii.net>
    xfrm/compat: pass on the translated length of a socket policy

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

Günther Noack <gnoack@google.com>
    HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Cen Zhang (Microsoft Security FORGE Labs) <blbllhy@gmail.com>
    xfrm: hold net_device reference under RCU in bundle creation

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: gadget: f_tcm: Track BOT command kref

Zhao Li <enderaoelyther@gmail.com>
    wifi: mac80211: fix use-after-free when MLO link setup is rolled back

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

Eric Dumazet <edumazet@kernel.org>
    net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()

Mike Rapoport (Microsoft) <rppt@kernel.org>
    userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Eric Dumazet <edumazet@kernel.org>
    udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()

Eric Dumazet <edumazet@kernel.org>
    sctp: use skb_set_transport_header_careful() in sctp_v6_err()

Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
    ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: flush pending references early before the folio limit

David Hildenbrand (Arm) <david@kernel.org>
    mm/memfd: handle GUP pins more reliably when write-sealing

Eric Dumazet <edumazet@kernel.org>
    ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()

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
    bpf: Require CAP_PERFMON for the dump of all storages of sockets

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to read pinned maps with special fields

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't write back through O_DIRECT handles

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: fix double conversion of DFS path in setup_dfs_ref()

Beata Michalska <beata.michalska@arm.com>
    arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Eric Dumazet <edumazet@kernel.org>
    net: gro: invalidate frag0 after a pull

Mehmet Fide <mehmet.fide@screeningeagle.com>
    wifi: mac80211: abort chanswitch when leaving an IBSS

Shivam Madlani <shivammadlani5@gmail.com>
    ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Josef Bacik <josef@toxicpanda.com>
    nvme-loop: delete the controller if a reset fails

sungbyeongchan <tjdqudcks0424@naver.com>
    virtio_ring: use shadow flags when detaching split descriptors

Kevin Dewald <kevin@simpleble.org>
    Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vdpa_sim: serialize IOTLB updates with dataplane access

Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
    9p: do not store the create fid on special files

Antony Antony <antony.antony@secunet.com>
    xfrm: state: exact mark/mask match for SPI-keyed control-plane SA lookups

Mikhail Malyshev <mike.malyshev@gmail.com>
    io_uring/io-wq: apply the current cpuset to new workers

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

Antonio Quartulli <antonio@mandelbit.com>
    tun: bound the NAPI receive queue

Jiayuan Chen <jiayuan.chen@linux.dev>
    ipv4: fix conntrack defrag forwarding after ip_frag_reinit()

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: fix mirror destination and source state tracking

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: clear stale state when creating an ARL entry

Jonas Gorski <jonas.gorski@gmail.com>
    net: dsa: b53: move writing ARL entries into their own functions

Ard Biesheuvel <ardb@kernel.org>
    efi/tpm: Allocate the event log from EFI loader data again

Ard Biesheuvel <ardb@kernel.org>
    x86/efi: Disregard the INITRD and MEMATTR config tables after kexec

Dave Young <dyoung@redhat.com>
    x86/efi: skip memattr table on kexec boot

Demi Marie Obenour <demi@invisiblethingslab.com>
    efi: Apply allowlist to EFI configuration tables when running under Xen

Demi Marie Obenour <demi@invisiblethingslab.com>
    efi: xen: Implement memory descriptor lookup based on hypercall

Filipe Manana <fdmanana@suse.com>
    btrfs: abort transaction on failure to update inode after hole punching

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
    Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: SMP: Serialize link key updates from smp_notify_keys()

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Changyul Lee <lcy8047@gmail.com>
    scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Kyle Mahlkuch <kmahlkuc@linux.ibm.com>
    scsi: lpfc: Fix race conditions in ELS retry handling

Julian Braha <julianbraha@gmail.com>
    irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Geert Uytterhoeven <geert+renesas@glider.be>
    firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: wake blocking lock waiters when a delegated lock is released

NeilBrown <neilb@suse.de>
    NFS: avoid spurious warning of lost lock that is being unlocked.

Qiqi Liu <liuqiqi@kylinos.cn>
    mm/page_alloc: apply per-task GFP context in bulk allocator

Brendan Jackman <jackmanb@google.com>
    mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
    iio: inv_sensors: prevent timestamps going back in time in transitions

Xu Rao <raoxu@uniontech.com>
    usb: xhci: disable the correct slot on alloc_dev failure

Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
    mei: me: add ice lake point LP iTouch DID

Kirtikumar Anandrao Ramchandani <kirtiar15502@gmail.com>
    dm: Reject table setup after queue or disk teardown

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: fix out-of-bounds read in dfs_parse_target_referral()

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't block dying tasks waiting for writeback on fsync

Zhao Li <enderaoelyther@gmail.com>
    wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers

Felix Radensky <fradensky@nvidia.com>
    hwmon: (pmbus/mp2975) Get vout fault limits dynamically

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Beata Michalska <beata.michalska@arm.com>
    arm64: errata: Add Cortex-A715/A720 AMU core counter workaround

Mahanta Jambigi <mjambigi@linux.ibm.com>
    net/smc: fix link group ownership in handshake abort

Mahanta Jambigi <mjambigi@linux.ibm.com>
    net/smc: fix lgr/lnk lifetime vs diag reader race

Gregory Price (Meta) <gourry@gourry.net>
    mm/mmzone: read each zoneref slot once when filtering by nodemask

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix double free and NULL deref in unregister_kretprobes()

Angel J <iamanaws@httpd.dev>
    ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: Expand key->{datalen,quotalen} to unsigned int

Chuck Lever <cel@kernel.org>
    tls: Consume empty data records in tls_sw_splice_read()

Jakub Kicinski <kuba@kernel.org>
    tls: Break the connection after a burst of empty data records

Alexei Lazar <alazar@nvidia.com>
    net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Chris Mason <mason@kernel.org>
    tcp: Drop any segments if DEFER_CONNECT is set.

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Eric Dumazet <edumazet@kernel.org>
    tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF

Chris Mason <mason@kernel.org>
    net: skbuff: uncharge trimmed zerocopy frags on error

Alexander Duyck <alexanderduyck@fb.com>
    net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: remember that the server may send CB_NOTIFY_LOCK

Waiman Long <longman@redhat.com>
    cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Denis V. Lunev <den@openvz.org>
    ovl: release the upperdir/workdir in-use locks before the umount sync

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Convert unsigned long to u64 for GC.

Kyle Zeng <kylebot@openai.com>
    net: skbuff: preserve fclone lifetime when freeing stolen heads

Mark Korenberg <socketpair@gmail.com>
    ublk: publish a new device by its id only once it is set up

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: prevent leak of workspace below maximum level

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: don't wait for ordered extents in do_zone_finish()

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: fix possible UAF in wait_eb_writebacks()

Tyler Baker <tyler.baker@oss.qualcomm.com>
    ASoC: soc-core: copy the DAI link names into the card

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix fast-path cancellation in gpiod_get_array()

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix GPIO descriptor leak in gpiod_get_array()

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages

Niklas Cassel <cassel@kernel.org>
    ata: libata-scsi: do not accept subpage code FFh in MODE SELECT

Benjamin Segall <bsegall@google.com>
    perf: Fix racy update of cpc->hrtimer_interval

Nickolai Zeldovich <nickolai@csail.mit.edu>
    sched/deadline: Fix this_bw on class change of a dying task

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()

Andrea Parri <parri.andrea@gmail.com>
    iov_iter: take an unsigned long segment count in import_iovec()

Abbott Liu <liuwenliang@huawei.com>
    initrd: flush deferred fput() before mounting root

Qingfang Deng <qingfang.deng@linux.dev>
    tcp: initialize send sequence numbers before deferring TFO

Timur Stukan <timur.stukan.linux@gmail.com>
    bonding: fix missing down path on speed/duplex failure after FAIL->UP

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

Linfeng Sun <linfeng.sun.dev@gmail.com>
    vhost-vdpa: initialize state before publishing cdev

Jia Jia <physicalmtea@gmail.com>
    vhost-scsi: do not count PI bytes in the data length

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    Bluetooth: validate retained LE Set CIG Parameters command length

Yifan Zhang <yfzhang23@stu.pku.edu.cn>
    Bluetooth: validate retained LE Create CIS command length

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect LTK encryption with RCU

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect link keys during LTK derivation

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Copy the LE accept list under hdev->lock

Akhil Arul <akhilarul324@gmail.com>
    Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained

Sergii Ushakov <sergiiushakov@google.com>
    virtio-blk: clamp max_segments to virtqueue ring size

Yu Zhang <yuz08559@gmail.com>
    vhost-vdpa: drop the parent's vq callback before the call fd is released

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

Niklas Cassel <cassel@kernel.org>
    ata: libata-eh: Retry non-NCQ commands when their sense data asks for it

Cen Zhang (Microsoft) <cenzhang@linux.microsoft.com>
    ipv6: fix fib6 walker UAF on NLM_F_REPLACE

James Calligeros <jcalligeros99@gmail.com>
    ASoC: tas2770: Configure transmit clock edge when setting DAI format

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let lwt_in progs call into IPv6 when it is disabled

Alexei Starovoitov <ast@kernel.org>
    bpf: Set a dst for test runs of lwt_in progs

Chris Mason <mason@kernel.org>
    bpf, cgroup: Keep the skb network offset signed

Chris Mason <mason@kernel.org>
    bpf: Require prog fd or capability for cgroup detach

Alexei Starovoitov <ast@kernel.org>
    bpf: Clamp the trace length before the skip test in stackid_init()

James Hilliard <james.hilliard1@gmail.com>
    ptp: vclock: preserve missing hardware timestamps

Filipe Manana <fdmanana@suse.com>
    btrfs: fix fiemap merging compressed extents

Filippo Falezza <effeffe99@gmail.com>
    wifi: ath10k: Stop unanswered temperature reads

Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
    9p: fall back to the normal open path for non-regular files

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
    9p: fix kernel-doc warning for enum p9_session_flags

Jiayuan Chen <jiayuan.chen@linux.dev>
    bpf: Fix stale skb->csum in bpf_redirect_neigh()

Chris Mason <mason@kernel.org>
    bpf: Reject raw tracepoint links on coming modules

Andrew Stellman <astellman@stellman-greene.com>
    nvme-hwmon: clamp threshold input before Kelvin conversion

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry

Björn Töpel <bjorn@kernel.org>
    bpf: Use the checked TCP header length in the syncookie helpers

Eric Dumazet <edumazet@google.com>
    tcp: annotate data-races around tp->rx_opt.user_mss

Geliang Tang <tanggeliang@kylinos.cn>
    tcp: add tcp_sock_set_maxseg

Eric Dumazet <edumazet@google.com>
    tcp: set TCP_USER_TIMEOUT locklessly

Eric Dumazet <edumazet@google.com>
    tcp: set TCP_SYNCNT locklessly

Ralf Lici <ralf@mandelbit.com>
    ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix spurious RST when SYN_RECV race is lost

Ilia Snezhkov <iasnezhkov@gmail.com>
    drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: dp: Unregister child devices on probe failure

AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
    drm/mediatek: dp: Add .wait_hpd_asserted() for AUX bus

AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
    drm/mediatek: dp: Use devm variant of drm_bridge_add()

Zi-Hao Huang <zi-hao.huang@mediatek.com>
    drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: read the flash back in read mode

Amir Tzin <amirtz@nvidia.com>
    net/mlx5: Fix left shift overflow calculating sf_bar_length

Jiri Pirko <jiri@nvidia.com>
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

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: require a NUL-terminated media name

Ian Rogers <irogers@google.com>
    watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

Ian Rogers <irogers@google.com>
    watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops

Ian Rogers <irogers@google.com>
    watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops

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

Ian Rogers <irogers@google.com>
    net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Christian Brauner <brauner@kernel.org>
    ext4: don't use the kiocb after a direct read was queued

Filipe Manana <fdmanana@suse.com>
    btrfs: tracepoints: fix wrong order when printing extent map type

Qu Wenruo <wqu@suse.com>
    btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST

Qu Wenruo <wqu@suse.com>
    btrfs: fix anon_dev leak when snapshot creation races with a root read

Martin Blumenstingl <martin.blumenstingl@googlemail.com>
    pinctrl: meson: meson8: fix I2S pin group names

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
    hugetlbfs: fix integer overflow in fallocate()

Chris Mason <mason@kernel.org>
    fork: clear p->mm when copy_process() fails

Jun Yang <junvyyang@tencent.com>
    net/sched: act_csum: reject over-long packets before adding the offset

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: sch_teql: unshare the header before writing and fix retry strip

Henry Martin <bsdhenrymartin@gmail.com>
    net: zero the tail of ha->addr when allocating address list entries

Suyuan Wang <stevewong@hust.edu.cn>
    net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

SeungJong Ha <engineer.jjhama@gmail.com>
    net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Kyle Zeng <kylebot@openai.com>
    net: openvswitch: make transport checksums writable

Willem de Bruijn <willemb@google.com>
    net: gso: cow head on tcp fraglist fallback to skb_segment

Blake Alexander <blake.alexander@airbus.com>
    net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Daniel Wade <danjwade95@gmail.com>
    net: af_key: fix use-after-free in dump_sp() on policy migrate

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

Ruoyu Wang <ruoyuw560@gmail.com>
    ntfs3: initialize err in attr_wof_frame_info

Michael S. Tsirkin <mst@redhat.com>
    vhost: reject used ring batches larger than the ring

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: TEE: Synchronize session lifetime

Arun Iyengar <aiyengar1990@gmail.com>
    net: stmmac: drop the rest of the frame when napi_build_skb() fails

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix false success return in process_system_preds()

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry on unmount from persistent handle reopen

Yingjie Wang <1075151112@qq.com>
    nvme: avoid wrapping admin_timeout and io_timeout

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

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_FILE_THPS on cross-node migration

Jan Glauber <jglauber@digitalocean.com>
    mm: fix shmem THP counters on migration

David Carlier <devnexen@gmail.com>
    tracing: Drop the synthetic event ref when clearing hist triggers

Steven Rostedt <rostedt@goodmis.org>
    tracing: Do not allow user events to add a system name

David Carlier <devnexen@gmail.com>
    tracing/user_events: Don't free an event that a dynamic event still references

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: check MAP_SHARED_VALIDATE mappings as shared

Moshe Shemesh <moshe@nvidia.com>
    RDMA/mlx5: Skip vport context query on FW without ib_virt support

Paul Moses <p@1g4.org>
    perf record: Reject CPU indices equal to the mask size

Ian Rogers <irogers@google.com>
    libperf cpumap: Add for_each_cpu() that skips the "any CPU" case

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry and inode on unmount from late oplock break

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: fail SMB2 responses with a bad signature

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

Kyle Zeng <kylebot@openai.com>
    tracing/filters: Treat zero-length dynamic strings as empty

Valentin Schneider <vschneid@redhat.com>
    tracing/filters: Dynamically allocate filter_pred.regex

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: fix use-after-free of fs->tag on device removal

Yunhui Cui <cuiyunhui@bytedance.com>
    riscv: Fix SR_SUM leakage across context switches

Aleksandr Loktionov <aleksandr.loktionov@intel.com>
    i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Filip Balluch <fballuch@redhat.com>
    i40e: fix freeing of TX rings on RX allocation failure

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate backup buffer size in command buffer processing

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: bound MKSSTAT lengths before rounding to pages

Martin Krastev <krastevm@vmware.com>
    drm/vmwgfx: Fix frame-size warning in vmw_mksstat_add_ioctl

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Drop BO usecnt before releasing the old FB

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

Christoph Hellwig <hch@lst.de>
    dma-pool: remove a __maybe_unused label in atomic_pool_expand

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Hold a runtime PM reference while allocating the binner BO

Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
    cpufreq: Skip inactive policies in cpufreq_driver_target()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Add and use cpufreq policy locking guards

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Split cpufreq_online()

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Consolidate some code in cpufreq_online()

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Ben Cressey <ben@cressey.dev>
    arm64: kexec: use a typed entry to fix kCFI oops

Mark Rutland <mark.rutland@arm.com>
    arm64: avoid executing padding bytes during kexec / hibernation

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

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: reject invalid reconnect_delay sysfs values


-------------

Diffstat:

 Documentation/arm64/silicon-errata.rst             |  12 +
 .../devicetree/bindings/watchdog/arm,sp805.yaml    |   1 +
 Documentation/filesystems/9p.rst                   |   2 +-
 Documentation/networking/kcm.rst                   |   3 +
 Makefile                                           |   4 +-
 arch/arm64/Kconfig                                 |  44 ++-
 arch/arm64/include/asm/cputype.h                   |   4 +
 arch/arm64/include/asm/kexec.h                     |   2 +
 arch/arm64/kernel/cpu_errata.c                     |  28 ++
 arch/arm64/kernel/cpufeature.c                     |   3 +-
 arch/arm64/kernel/machine_kexec.c                  |   7 +-
 arch/arm64/kernel/relocate_kernel.S                |  11 +-
 arch/arm64/kernel/topology.c                       |   3 +-
 arch/arm64/kernel/vmlinux.lds.S                    |   7 +
 arch/arm64/kvm/vgic/vgic-its.c                     |  19 +-
 arch/arm64/kvm/vgic/vgic.c                         | 170 +++++-----
 arch/arm64/tools/cpucaps                           |   1 +
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/riscv/kernel/entry.S                          |   6 +-
 arch/riscv/mm/init.c                               |  14 +-
 arch/x86/kernel/cpu/hygon.c                        |   3 +
 arch/x86/platform/efi/efi.c                        |  34 ++
 arch/x86/platform/efi/quirks.c                     |   1 +
 block/blk-mq-sched.c                               |   9 +-
 block/genhd.c                                      |   2 +-
 block/ioctl.c                                      |   2 +-
 drivers/acpi/device_pm.c                           |  73 +----
 drivers/acpi/glue.c                                |   8 +-
 drivers/acpi/scan.c                                |  40 +--
 drivers/ata/libata-eh.c                            |  14 +-
 drivers/ata/libata-scsi.c                          |  79 +++--
 drivers/block/ublk_drv.c                           |  23 +-
 drivers/block/virtio_blk.c                         |  81 ++++-
 drivers/block/xen-blkback/xenbus.c                 |   9 +
 drivers/char/virtio_console.c                      |   9 +-
 drivers/cpufreq/cpufreq.c                          | 206 ++++++------
 drivers/firmware/arm_scmi/Kconfig                  |   2 +-
 drivers/firmware/efi/efi.c                         |  18 +-
 drivers/firmware/efi/libstub/tpm.c                 |   2 +-
 drivers/gpio/gpio-loongson.c                       |   2 +-
 drivers/gpio/gpio-mlxbf2.c                         |  29 +-
 drivers/gpio/gpio-xlp.c                            |   2 +-
 drivers/gpio/gpiolib.c                             |  45 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   6 -
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c             |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  45 +--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  62 +++-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  34 +-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/drm_syncobj.c                      |  45 ++-
 drivers/gpu/drm/i915/display/intel_psr.c           |  36 ++-
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  64 +++-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   9 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   2 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 drivers/gpu/drm/vc4/vc4_crtc.c                     |  87 +++---
 drivers/gpu/drm/vc4/vc4_v3d.c                      |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            |   8 +
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c      |  55 ++--
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                |  62 ++--
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c             |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c       |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c            |  18 +-
 drivers/hid/hid-logitech-hidpp.c                   |  15 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   6 +
 drivers/hwmon/nct6775-core.c                       |   6 +
 drivers/hwmon/pmbus/mp2975.c                       | 201 ++++++------
 .../iio/common/inv_sensors/inv_sensors_timestamp.c |  15 +-
 drivers/infiniband/hw/mlx5/main.c                  |   3 +-
 drivers/input/mouse/elan_i2c_core.c                |   3 +-
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/irqchip/irq-gic-v3-its.c                   |   3 +-
 drivers/md/dm.c                                    |   6 +-
 drivers/misc/mei/hw-me-regs.h                      |   1 +
 drivers/misc/mei/pci-me.c                          |   1 +
 drivers/mtd/nand/raw/nand_samsung.c                |   6 +-
 drivers/net/bonding/bond_main.c                    |  63 ++--
 drivers/net/can/dev/netlink.c                      |   4 +-
 drivers/net/dsa/b53/b53_common.c                   | 173 ++++++++---
 drivers/net/dsa/b53/b53_priv.h                     |   4 +
 drivers/net/dsa/bcm_sf2.c                          |   4 +
 drivers/net/dsa/mv88e6xxx/chip.c                   |   2 +-
 drivers/net/dsa/ocelot/felix.c                     |  13 +-
 drivers/net/ethernet/adaptec/starfire.c            |   6 +-
 .../chelsio/inline_crypto/chtls/chtls_cm.c         |   6 +-
 .../chelsio/inline_crypto/chtls/chtls_cm.h         |   2 +-
 drivers/net/ethernet/google/gve/gve.h              |   8 +-
 drivers/net/ethernet/google/gve/gve_main.c         | 139 +++++++--
 drivers/net/ethernet/google/gve/gve_rx.c           |   4 +-
 drivers/net/ethernet/google/gve/gve_rx_dqo.c       |   4 +-
 drivers/net/ethernet/google/gve/gve_utils.c        |  12 +-
 drivers/net/ethernet/google/gve/gve_utils.h        |   2 +-
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c     |   9 +-
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h        |  21 ++
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  15 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |   7 +-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |  17 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 166 ++++++----
 drivers/net/tap.c                                  |   6 +-
 drivers/net/tun.c                                  |  60 +++-
 drivers/net/wireless/ath/ath10k/core.c             |   1 +
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 +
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
 drivers/nvme/target/loop.c                         |   6 +-
 drivers/nvme/target/nvmet.h                        |   2 +
 drivers/nvme/target/passthru.c                     |   5 +
 drivers/nvme/target/tcp.c                          |  15 +-
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/ptp/ptp_vclock.c                           |   2 +
 drivers/scsi/ch.c                                  |   6 +-
 drivers/scsi/lpfc/lpfc_els.c                       |  29 +-
 drivers/scsi/lpfc/lpfc_hbadisc.c                   |  11 +-
 drivers/scsi/pm8001/pm8001_defs.h                  |   1 +
 drivers/scsi/pm8001/pm8001_init.c                  |  15 +-
 drivers/scsi/pm8001/pm80xx_hwi.c                   |  15 +-
 drivers/spi/spi-tegra210-quad.c                    |   3 +
 drivers/target/target_core_sbc.c                   |   6 +
 drivers/ufs/core/ufs-debugfs.c                     |   8 +-
 drivers/ufs/core/ufs-hwmon.c                       |  12 +-
 drivers/ufs/core/ufs-sysfs.c                       |  35 ++-
 drivers/ufs/core/ufs_bsg.c                         |   4 +-
 drivers/ufs/core/ufshcd-priv.h                     |   5 +
 drivers/ufs/core/ufshcd.c                          |   7 +-
 drivers/ufs/host/ufs-mediatek.c                    |  11 +-
 drivers/usb/class/cdc-acm.c                        |  12 +
 drivers/usb/dwc2/core.h                            |   1 +
 drivers/usb/dwc2/gadget.c                          |  17 +-
 drivers/usb/dwc2/hcd.c                             |  15 +
 drivers/usb/dwc3/dwc3-am62.c                       |   4 +-
 drivers/usb/gadget/function/f_tcm.c                |   3 +-
 drivers/usb/gadget/function/u_ether.c              |  23 +-
 drivers/usb/gadget/legacy/inode.c                  |   1 +
 drivers/usb/gadget/udc/bdc/bdc_udc.c               |   3 +-
 drivers/usb/gadget/udc/pch_udc.c                   |  26 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   8 +-
 drivers/usb/host/oxu210hp-hcd.c                    |  23 +-
 drivers/usb/host/xhci.c                            |   4 +-
 drivers/usb/isp1760/isp1760-hcd.c                  |  11 +
 drivers/usb/renesas_usbhs/mod_host.c               |   7 +
 drivers/usb/storage/ene_ub6250.c                   | 110 ++++---
 drivers/usb/storage/onetouch.c                     |   8 +-
 drivers/usb/storage/shuttle_usbat.c                |   4 +-
 drivers/usb/storage/transport.c                    |  31 +-
 drivers/usb/storage/transport.h                    |   5 +
 drivers/usb/storage/unusual_ene_ub6250.h           |   2 +-
 drivers/usb/usbip/vhci_rx.c                        |   1 +
 drivers/usb/usbip/vudc_tx.c                        |   2 +-
 drivers/vdpa/vdpa_sim/vdpa_sim.c                   |   4 +
 drivers/vhost/scsi.c                               |   3 +-
 drivers/vhost/vdpa.c                               |  87 +++++-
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
 drivers/xen/efi.c                                  |  61 ++++
 drivers/xen/events/events_base.c                   |  11 +-
 drivers/xen/xen-pciback/conf_space.c               |  15 +-
 fs/9p/v9fs.h                                       |  22 +-
 fs/9p/vfs_inode.c                                  |  11 +
 fs/9p/vfs_inode_dotl.c                             |  31 +-
 fs/btrfs/disk-io.c                                 |  13 +
 fs/btrfs/extent_io.c                               |   5 +-
 fs/btrfs/file.c                                    |  22 +-
 fs/btrfs/ioctl.c                                   |   8 +-
 fs/btrfs/reflink.c                                 |  15 +-
 fs/btrfs/send.c                                    |  78 ++++-
 fs/btrfs/transaction.c                             |   9 +-
 fs/btrfs/volumes.c                                 |   8 +-
 fs/btrfs/zoned.c                                   |  16 +-
 fs/btrfs/zstd.c                                    |  11 +-
 fs/ext4/file.c                                     |   6 +-
 fs/fuse/file.c                                     |   4 +
 fs/fuse/virtio_fs.c                                |  10 +-
 fs/hugetlbfs/inode.c                               |   8 +-
 fs/kernfs/file.c                                   |  10 +-
 fs/nfs/nfs4_fs.h                                   |   1 +
 fs/nfs/nfs4proc.c                                  |  24 +-
 fs/nfs/nfs4state.c                                 |   3 +-
 fs/nfsd/nfs4callback.c                             | 159 +++++++---
 fs/nfsd/nfs4layouts.c                              |   7 +-
 fs/nfsd/nfs4proc.c                                 |   3 +-
 fs/nfsd/nfs4state.c                                |  20 +-
 fs/nfsd/state.h                                    |   7 +-
 fs/ntfs3/attrib.c                                  |   8 +-
 fs/ocfs2/mmap.c                                    |  12 +-
 fs/ocfs2/quota_local.c                             |  13 +-
 fs/overlayfs/overlayfs.h                           |   1 +
 fs/overlayfs/super.c                               |  18 +-
 fs/overlayfs/util.c                                |  12 +
 fs/read_write.c                                    |  10 +-
 fs/smb/client/cifs_dfs_ref.c                       |   2 +-
 fs/smb/client/cifsacl.c                            |   6 +-
 fs/smb/client/cifsfs.c                             |   8 +-
 fs/smb/client/cifsglob.h                           |   1 +
 fs/smb/client/connect.c                            |   5 +-
 fs/smb/client/dfs_cache.c                          |  22 +-
 fs/smb/client/dfs_cache.h                          |   3 +-
 fs/smb/client/file.c                               |  96 ++++--
 fs/smb/client/misc.c                               |   6 +-
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/transport.c                          |   8 +
 fs/userfaultfd.c                                   |   3 +
 include/asm-generic/tlb.h                          |   6 +-
 include/linux/cpufreq.h                            |   6 +
 include/linux/efi.h                                |  14 +
 include/linux/if_vlan.h                            |   2 +
 include/linux/iio/common/inv_sensors_timestamp.h   |   3 +-
 include/linux/initrd.h                             |   2 +
 include/linux/io_uring_types.h                     |  15 +-
 include/linux/kernfs.h                             |   2 +-
 include/linux/key.h                                |   4 +-
 include/linux/mm.h                                 |   2 +
 include/linux/mroute_base.h                        |   2 +
 include/linux/nfs_fs_sb.h                          |   1 +
 include/linux/ptp_clock_kernel.h                   |   2 +-
 include/linux/skbuff.h                             |   1 +
 include/linux/tcp.h                                |   9 +-
 include/linux/uio.h                                |   8 +-
 include/net/af_unix.h                              |   6 +-
 include/net/bluetooth/hci_core.h                   |   9 +
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/l2cap.h                      |   5 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/esp.h                                  |  51 +++
 include/net/gro.h                                  |   6 +-
 include/net/inet_common.h                          |   2 +-
 include/net/inet_connection_sock.h                 |   5 +-
 include/net/ip_vs.h                                |   1 -
 include/net/tcp.h                                  |  17 +-
 include/net/tls.h                                  |   1 +
 include/net/xfrm.h                                 |   5 +-
 include/trace/events/btrfs.h                       |   2 +-
 init/do_mounts_rd.c                                |   5 +
 init/initramfs.c                                   |  10 +
 init/main.c                                        |   8 +-
 io_uring/cancel.c                                  |   3 +
 io_uring/filetable.c                               |   3 +
 io_uring/io-wq.c                                   |  36 ++-
 io_uring/io_uring.c                                |  37 ++-
 io_uring/net.c                                     |  12 +
 io_uring/tctx.c                                    |  13 +-
 io_uring/timeout.c                                 |  83 +++--
 kernel/bpf/cgroup.c                                |  48 ++-
 kernel/bpf/core.c                                  |   8 +-
 kernel/bpf/helpers.c                               |   8 +-
 kernel/bpf/inode.c                                 |   5 +
 kernel/bpf/stackmap.c                              |  12 +-
 kernel/bpf/syscall.c                               |  35 ++-
 kernel/bpf/verifier.c                              |  47 ++-
 kernel/cgroup/cgroup.c                             |  29 +-
 kernel/cgroup/cpuset.c                             |  11 +-
 kernel/dma/pool.c                                  |  13 +-
 kernel/dma/swiotlb.c                               |  16 +-
 kernel/events/core.c                               |  31 +-
 kernel/fork.c                                      |  15 +-
 kernel/futex/requeue.c                             |  11 +-
 kernel/kprobes.c                                   |   8 +-
 kernel/sched/deadline.c                            |   2 +-
 kernel/trace/bpf_trace.c                           |   4 +-
 kernel/trace/fgraph.c                              |  39 ++-
 kernel/trace/ring_buffer.c                         |  11 +-
 kernel/trace/trace.h                               |   2 +
 kernel/trace/trace_events_filter.c                 | 152 ++++++---
 kernel/trace/trace_events_hist.c                   |  31 +-
 kernel/trace/trace_events_trigger.c                |   2 +
 kernel/trace/trace_events_user.c                   |   7 +
 kernel/trace/trace_recursion_record.c              |   2 +-
 kernel/user_namespace.c                            |   9 +
 lib/bootconfig.c                                   |  17 +-
 lib/iov_iter.c                                     |   6 +-
 mm/khugepaged.c                                    |   6 +
 mm/memfd.c                                         |  12 +-
 mm/memory.c                                        |   4 +-
 mm/migrate.c                                       |   9 +
 mm/mmu_gather.c                                    |  10 +-
 mm/mmzone.c                                        |   9 +-
 mm/page_alloc.c                                    |   8 +-
 net/8021q/vlan_dev.c                               |  10 +
 net/bluetooth/hci_core.c                           |  82 ++++-
 net/bluetooth/hci_debugfs.c                        |  32 +-
 net/bluetooth/hci_event.c                          |  42 ++-
 net/bluetooth/hci_sync.c                           | 346 ++++++++++++++++-----
 net/bluetooth/l2cap_core.c                         |  41 ++-
 net/bluetooth/mgmt.c                               |  57 +++-
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 ++
 net/bluetooth/rfcomm/sock.c                        |  41 ++-
 net/bluetooth/rfcomm/tty.c                         |  55 ++--
 net/bluetooth/smp.c                                |  67 +++-
 net/bpf/test_run.c                                 |   3 +-
 net/can/j1939/socket.c                             |   2 +-
 net/core/bpf_sk_storage.c                          |   4 +
 net/core/dev.c                                     |  16 +-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |  20 +-
 net/core/gro.c                                     |  24 +-
 net/core/skbuff.c                                  |  15 +-
 net/core/skmsg.c                                   |  12 +-
 net/core/sock_map.c                                |   4 +-
 net/core/sock_reuseport.c                          |  12 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ipv4/af_inet.c                                 |  10 +-
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/esp4_offload.c                            |   1 +
 net/ipv4/inet_connection_sock.c                    |   7 +
 net/ipv4/ip_fragment.c                             |   2 +
 net/ipv4/ipmr.c                                    | 102 +++---
 net/ipv4/tcp.c                                     |  80 ++---
 net/ipv4/tcp_cong.c                                |   6 +-
 net/ipv4/tcp_fastopen.c                            |   2 +
 net/ipv4/tcp_input.c                               |  20 +-
 net/ipv4/tcp_ipv4.c                                |  11 +-
 net/ipv4/tcp_metrics.c                             |   8 +-
 net/ipv4/tcp_minisocks.c                           |  14 +-
 net/ipv4/tcp_offload.c                             |   5 +
 net/ipv4/tcp_output.c                              |   6 +-
 net/ipv4/tcp_timer.c                               |  46 +--
 net/ipv4/udp_offload.c                             |   1 +
 net/ipv6/esp6.c                                    |   9 +
 net/ipv6/esp6_offload.c                            |   1 +
 net/ipv6/ip6_fib.c                                 |  50 ++-
 net/ipv6/ip6mr.c                                   |  74 ++---
 net/ipv6/mcast_snoop.c                             |   2 +
 net/ipv6/route.c                                   |  23 +-
 net/ipv6/tcp_ipv6.c                                |  11 +-
 net/ipv6/tcpv6_offload.c                           |   5 +
 net/ipv6/udp.c                                     |   8 +-
 net/kcm/kcmsock.c                                  |  16 +-
 net/key/af_key.c                                   |   9 +-
 net/l2tp/l2tp_netlink.c                            |  10 +-
 net/mac80211/ibss.c                                |  10 +
 net/mac80211/link.c                                |   2 +
 net/mptcp/options.c                                |  11 +-
 net/mptcp/protocol.c                               |  11 +-
 net/mptcp/protocol.h                               |   6 +-
 net/mptcp/subflow.c                                |   3 +
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/ipvs/ip_vs_conn.c                    | 111 ++++---
 net/netfilter/ipvs/ip_vs_sync.c                    |   2 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_extend.c                |  31 +-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  20 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/openvswitch/actions.c                          |  80 +++--
 net/openvswitch/flow.c                             |   4 +-
 net/packet/af_packet.c                             |  39 ++-
 net/phonet/af_phonet.c                             |   4 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 +-
 net/sctp/ipv6.c                                    |   6 +-
 net/sctp/socket.c                                  |   5 +-
 net/smc/af_smc.c                                   |  21 +-
 net/smc/smc.h                                      |   1 +
 net/smc/smc_close.c                                |  14 +
 net/smc/smc_core.c                                 |  82 +++--
 net/smc/smc_core.h                                 |   6 +-
 net/smc/smc_diag.c                                 |  12 +-
 net/tipc/crypto.c                                  |   5 +-
 net/tipc/link.c                                    |  13 +-
 net/tipc/netlink.c                                 |   3 +-
 net/tipc/socket.c                                  |  12 +-
 net/tls/tls_main.c                                 |   3 +
 net/tls/tls_sw.c                                   |  90 ++++--
 net/unix/garbage.c                                 |  10 +-
 net/wireless/util.c                                |   2 +-
 net/x25/af_x25.c                                   |   1 +
 net/xdp/xdp_umem.c                                 |  22 +-
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_policy.c                             |  22 +-
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              |  60 +++-
 net/xfrm/xfrm_user.c                               |  28 +-
 scripts/Makefile.compiler                          |   8 +-
 security/keys/trusted-keys/trusted_tee.c           |  86 +++--
 security/selinux/hooks.c                           |   4 +-
 sound/core/timer.c                                 |  28 +-
 sound/pci/hda/patch_realtek.c                      |  24 +-
 sound/soc/amd/yc/acp6x-mach.c                      |   7 +
 sound/soc/codecs/nau8822.c                         |   2 +
 sound/soc/codecs/tas2770.c                         |   9 +
 sound/soc/codecs/tas2770.h                         |  10 +
 sound/soc/fsl/fsl_asrc_dma.c                       |  27 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |  10 +-
 sound/soc/rockchip/Kconfig                         |   4 +
 sound/soc/soc-core.c                               |  16 +
 sound/usb/endpoint.c                               |   4 +-
 tools/bootconfig/main.c                            |  24 +-
 tools/lib/perf/include/perf/cpumap.h               |   6 +
 tools/perf/builtin-record.c                        |   8 +-
 tools/testing/selftests/bpf/config                 |   1 -
 tools/testing/selftests/bpf/prog_tests/bpf_nf.c    |   7 -
 tools/testing/selftests/bpf/progs/test_bpf_nf.c    | 108 -------
 tools/virtio/virtio-trace/trace-agent.c            |   2 +-
 tools/virtio/virtio_test.c                         |   2 +-
 431 files changed, 5823 insertions(+), 2511 deletions(-)


