Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910106;
	b=klciKsw/JZ37f5fPIr+7Tj/ZqgE75y1USyv+2X2/lBcX/yDbseWQTjx25yntqHdCvU9E
	 APWAUbnZCPaOTOqWUN2chLBj1POYnXuoKdVWio3ivh43787B5sk7hHhfxLC9pkGrfOtKo
	 wPSaRkOe2CQxy+4eJZ5GMZzZ4v8Eo/nNP0ABpGJ91Du1QxsnjF0i9B2lBcFSTri19mOus
	 QwKNC2mlX+hqIS5WLMK7PMkE8QOeClTq1Kqf8vcx/xGiUBanf6dskZe00JfLD/mmL/rNB
	 WhAqGJhbtHmKLtaVFosPkkGfqyZH7aBxz2/YfPmw8lt+BOBb2MKfuaZgv7R29MB0m4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=rkClt+GSg8aGnulsgcRdXt6h9LtQ0rzsam0xD1xqcXQ=;
	b=N5QhEiXWfZjZJWP7Im3YS/eeUT92k1vGF7MsjrQ77/vXDzQCDTWitDMCGEQ+NNaKbcCk
	 F6HWxCeFJoXpdYv7tLwdTRwZR/d4hKyxl6sWUIcJrURcx0dbeoY9SdYqk9CAcg9ajBB2c
	 awAKMkv77/FYmxePseArL5Qz8WHilVg0oxUKBFESVNScsNUYmnTuFj1WvO+ROBK/GdoOU
	 tDcvck52JNMbCT2Oq70RCQPSfIkmXGzM1trj4RD7s2ajE38ALwYG65NTFEyRdwYKeQQfp
	 ZrYZtBvZ3Khc7PwEbNUUhwowdoKY6jvUrgG4pjSX/KigYw1N5InAIZNV5a/xPZ1Xffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNeZzcB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20066606A325;
	Thu, 10 Dec 2026 13:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dNeZzcB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A53551F00936;
	Thu, 10 Dec 2026 13:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910105;
	bh=rkClt+GSg8aGnulsgcRdXt6h9LtQ0rzsam0xD1xqcXQ=;
	h=From:To:Cc:Subject:Date;
	b=dNeZzcB6hVo6fhbtnGs2BtZkidtjB1rWTZCERbh5zVY1zsBdTe1F4EKcaXnfb58NR
	 GSxXGXuRVs91TWJ1SmEI6+7KsyNKqEAx+HSJzjRrYIb98gMzLVKWPNdS3v03IMCSJF
	 oM5q93FkLdZ10KxwpYQFjyQpocF+PsaAx1VSjJao=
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
Subject: [PATCH 6.12 000/592] 6.12.122-rc1 review
Date: Thu, 10 Dec 2026 14:31:11 +0100
Message-ID: <20261210134032.263532301@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.12.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.12.122-rc1
X-KernelTest-Deadline: 2026-12-12T13:40+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.12.122 release.
There are 592 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sat, 12 Dec 2026 13:39:25 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.12.122-rc1

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: clear stale buf->page after recycling on skb build failure

Pascal Kneuper <PKneuper@dspace.de>
    net: stmmac: restore NET_IP_ALIGN in the RX DMA offset

Furong Xu <0x1207@gmail.com>
    net: stmmac: Apply new page pool parameters when SPH is enabled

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
    usb: host: ehci-orion: fix the probe without DT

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

Fabrice Gasnier <fabrice.gasnier@foss.st.com>
    usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    usb-storage: reject too small values in max_sectors_store()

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

Josef Bacik <josef@toxicpanda.com>
    usb: gadget: f_fs: let the request keep its fence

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
    mptcp: push queued data on passive TFO subflows becoming established

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: use sk instead of casting msk in check_fully_established()

Quanye Yang <quanyeyang@proton.me>
    mptcp: push pending data after a sendmsg copy fault

Chris Mason <mason@kernel.org>
    mptcp: initialize drop_req in subflow_init_req()

Geliang Tang <geliang@kernel.org>
    mptcp: fix dummy mapping of overlapping segments

Chris Mason <mason@kernel.org>
    mptcp: drain the queues of a listen() that fails

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't send a FIN before the pending data on fallback

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: don't leak an orphan when the PM closes its last subflow

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: do not use a raised snd_wnd for the send window

Chris Mason <mason@kernel.org>
    mptcp: clear inet_opt in the child of an IPv6 listener

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: release sock lock while waiting for data in recvmsg

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads

Yige Jiang <yigejiang86@gmail.com>
    virtio: Release the OF node when unregistering the device

Alice Ryhl <aliceryhl@google.com>
    workqueue: fix cancel_work_sync() on ordered workqueues

Shance Luo <luoshance@hygon.cn>
    x86/CPU: Fix FPDSS on Hygon

Nicolas Brainez <nicolas@brainez.net>
    efistub/x86: Fix the size type of the Apple properties protocol

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: composite: pass the validated interface index

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Andrii Tereshchenko <opensource@andrii.net>
    xfrm/compat: pass on the translated length of a socket policy

Sewook Seo <sewookseo@google.com>
    xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix IPv6 first-fragment protocol decode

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

Carlos Maiolino <cem@kernel.org>
    xfs: force all shared extent swap to use rmap shared path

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

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Hold file reference in splice buffer_ref

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags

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
    nfsd: move cb_need_restart flag into cb_flags

Jeff Layton <jlayton@kernel.org>
    nfsd: only check RPC_SIGNALLED() when restarting rpc_task

Jeff Layton <jlayton@kernel.org>
    nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_done()

Ivy Lopez <skunkolee@gmail.com>
    net: starfire: fix ioaddr sign-extension causing ioremap() failure

Pin-yen Lin <treapking@google.com>
    gve: Fix link flap after ethtool ops

Debarghya Kundu <debarghyak@google.com>
    gve: Fix backward stats when interface goes down or configuration is adjusted

Jeff Layton <jlayton@kernel.org>
    nfsd: prepare nfsd4_cb_sequence_done() for error handling rework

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

Tejun Heo <tj@kernel.org>
    sched_ext: Fix this_rq() assumptions in dispatch kfuncs

Mahe Tardy <mahe.tardy@gmail.com>
    selftests/bpf: add cgroup skb direct packet access test

Hans de Goede <hdegoede@redhat.com>
    power: supply: Use power_supply_external_power_changed() in __power_supply_changed_work()

Cen Zhang (Microsoft Security FORGE Labs) <blbllhy@gmail.com>
    xfrm: hold net_device reference under RCU in bundle creation

Thinh Nguyen <Thinh.Nguyen@synopsys.com>
    usb: gadget: f_tcm: Track BOT command kref

Andrey Misiurov <andrey.misyrov@gmail.com>
    Input: elan_i2c - release firmware on the too-small error path

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: let the application read data that arrived before CLEAR

Bernard Pidoux <bernard.f6bvp@gmail.com>
    netrom: let the application read data that arrived before DISC

Bernard Pidoux <bernard.f6bvp@gmail.com>
    ax25: let the application read data that arrived before DISC

Beata Michalska <beata.michalska@arm.com>
    arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Catalin Marinas <catalin.marinas@arm.com>
    arm64: cputype: Add C1-Pro definitions

Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
    arm64: cputype: Add Cortex-A720AE definitions

Zihan Xi <zihanx@nebusec.ai>
    ipvs: avoid stack overflow from recursive connection expiration

Julian Anastasov <ja@ssi.bg>
    ipvs: fix problems during connection deletion

Abhiraj Dutta <abhirajdutta7@gmail.com>
    ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx

Abhiraj Dutta <abhirajdutta7@gmail.com>
    ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx

Rongen Wang <security@nitrohex.com>
    ALSA: timer: Protect the slave instance flags with the timer lock

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Don't queue playback URBs after stop

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: don't use read data that failed signature verification

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: zero the entire Get Log Page transfer buffer

Tony Luck <tony.luck@intel.com>
    x86/resctrl: Add SNC support for Granite Rapids "D" CPU

Juan Parrado <jparrado.1817@gmail.com>
    Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30

Sergei Kuznetsov <kernel@phnx47.net>
    Input: xpad - add GameSir G7 Pro support

Hungyu Lin <dennylin0707@gmail.com>
    fuse: clear the old EOF tail before writeback-cache writes

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Look up the async page flip fence before committing the flip

David Francis <David.Francis@amd.com>
    drm/amdkfd: Acquire buffers in CRIU queue restore (again)

Lang Yu <lang.yu@amd.com>
    drm/amdkfd: Remove an unused parameter in queue creation

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: unwind module init on failure

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: release the IMU firmware with the other GFX microcode

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Clear CFF state on flip flush

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Re-arm PSR after flush

Fernand Sieber <sieberf@amazon.com>
    sched/core: Rank DL server picks as deadline in the core-wide pick

Marco Giunta <marco_giunta@outlook.it>
    ASoC: aw88399: fix register used to disable I2S TX

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Alexei Starovoitov <ast@kernel.org>
    libbpf: Fix struct_ops members 59-61 and optional struct_ops maps

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Keep the parser and sk_data_ready in sync

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix slices behind the end of an XDP packet

Alexei Starovoitov <ast@kernel.org>
    bpf, arm64: Restore the shadow call stack pointer after an exception

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for the dump of all storages of sockets

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to read pinned maps with special fields

Alexei Starovoitov <ast@kernel.org>
    bpf: Limit reads of variables of the kernel

Feng Yang <yangfeng@kylinos.cn>
    bpf: Streamline allowed helpers between tracing and base sets

Anton Protopopov <aspsk@isovalent.com>
    bpf: Refactor check_pseudo_btf_id

Anton Protopopov <aspsk@isovalent.com>
    bpf: Add a __btf_get_by_fd helper

Marco Elver <elver@google.com>
    bpf: Refactor bpf_tracing_func_proto() and remove bpf_get_probe_write_proto()

Marco Elver <elver@google.com>
    bpf: Remove bpf_probe_write_user() warning message

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the attach type when a cgroup link gets another program

Alexei Starovoitov <ast@kernel.org>
    bpf: Leave nothing behind in the frame of bpf_throw()

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not trust the neighbour of tp_btf/neigh_create

Alexei Starovoitov <ast@kernel.org>
    bpf: Check that a program and a struct_ops map are for the same struct

Alexei Starovoitov <ast@kernel.org>
    bpf: Reserve cookie and ip in the trampoline for tail calls

Alexei Starovoitov <ast@kernel.org>
    bpf: Compare what a hook tells next to its prototype at tail calls

Alexei Starovoitov <ast@kernel.org>
    bpf: Take the attach type of the target for tail calls of an extension

Alexei Starovoitov <ast@kernel.org>
    bpf: Check that an extension fits the hook of its target

Jan Schär <jan@jschaer.ch>
    gpiolib: fix inverted trace values in gpiod_get_array_value()

Florian Fainelli <florian.fainelli@broadcom.com>
    net: dsa: b53: clear stale state when creating an ARL entry

Jonas Gorski <jonas.gorski@gmail.com>
    net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision

Rodrigo Vivi <rodrigo.vivi@intel.com>
    drm/xe/hwmon: Unregister hwmon before the device is unplugged

Ard Biesheuvel <ardb@kernel.org>
    efi/tpm: Allocate the event log from EFI loader data again

Ard Biesheuvel <ardb@kernel.org>
    x86/efi: Disregard the INITRD and MEMATTR config tables after kexec

Dave Young <dyoung@redhat.com>
    x86/efi: skip memattr table on kexec boot

Filipe Manana <fdmanana@suse.com>
    btrfs: fix double release of space when cloning compressed inline extent

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: fix UAF due to race between putting workspace and reclaim

Hugo Sales <hugo@hsal.es>
    cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: avoid waiting for TPACKET_V3 copies at retirement

Thaison Phan <thaisonphan@google.com>
    tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Tianyi Gao <tianyi@cloudflare.com>
    xsk: reject TX checksum requests that overflow skb->csum_start

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Use controller handles for periodic advertising

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Fix remaining advertising instance UAFs

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix return code handling in invalidate_keyring_keys()

Jarkko Sakkinen <jarkko@kernel.org>
    s390/cert_store: Hold keyring->sem while reading the keyring

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    Bluetooth: L2CAP: return LE credits from recvmsg under the conn lock

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Free mailbox state on mapping failure

Julian Braha <julianbraha@gmail.com>
    irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

David Cemin <dcemin@nvidia.com>
    firmware: arm_ffa: Compare notify_id when looking up notifier callbacks

Qu Wenruo <wqu@suse.com>
    btrfs: fix the fsverity callback where unexpected range is verified

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: wake blocking lock waiters when a delegated lock is released

Kang Chen <k.chen@smail.nju.edu.cn>
    sched_ext: make DSQ iterator stay drained after NULL

Qiqi Liu <liuqiqi@kylinos.cn>
    mm/page_alloc: apply per-task GFP context in bulk allocator

Brendan Jackman <jackmanb@google.com>
    mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
    mei: me: add ice lake point LP iTouch DID

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: synchronize updates of descriptor labels

Vishwaroop A <va@nvidia.com>
    spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    cpufreq: Force passing target frequency to driver during resume

Mani Tofigh <mt4022@columbia.edu>
    btrfs: fix bio counter and bioc leak when async checksumming fails

David Sterba <dsterba@suse.com>
    btrfs: rename ret to status in btrfs_submit_chunk()

David Sterba <dsterba@suse.com>
    btrfs: change return type of btrfs_bio_csum() to int

David Sterba <dsterba@suse.com>
    btrfs: change return type of btrfs_lookup_bio_sums() to int

Filipe Manana <fdmanana@suse.com>
    btrfs: avoid unnecessary bio dereference at run_one_async_done()

David Sterba <dsterba@suse.com>
    btrfs: use BTRFS_PATH_AUTO_FREE in btrfs_lookup_bio_sums()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Fix double free and NULL deref in unregister_kretprobes()

Angel J <iamanaws@httpd.dev>
    ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone

Chuck Lever <chuck.lever@oracle.com>
    tls: Consume empty data records in tls_sw_splice_read()

Jakub Kicinski <kuba@kernel.org>
    tls: Break the connection after a burst of empty data records

Alexei Lazar <alazar@nvidia.com>
    net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Tao Cui <cuitao@kylinos.cn>
    sched_ext: Reject DSQ iterator kfuncs in tracing programs

Daniel Charles <daniel.charles@intel.com>
    drm/xe/pm: Apply tile workarounds after PCODE initialization

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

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

Alexander Duyck <alexanderduyck@fb.com>
    fbnic: Suspend phylink after taking the datapath down in ndo_stop

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: remember that the server may send CB_NOTIFY_LOCK

Jeff Layton <jlayton@kernel.org>
    NFS: stamp after the server's ctime when truncating under delegated times

Jeff Layton <jlayton@kernel.org>
    NFS: don't let delegated c/mtime stamps go backward

Waiman Long <longman@redhat.com>
    cgroup/cpuset: Protect current->mems_allowed read in cpuset_fork()

Orgad Shaneh <orgads@gmail.com>
    net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Convert unsigned long to u64 for GC.

Jiayuan Chen <jiayuan.chen@linux.dev>
    net: raw: fix ICMP unreachable sent when receive queue is full

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: free stashed Rx frame when cleaning the ring

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: do not free in-flight frags on XDP_TX completion

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ice: xsk: fix leaking Rx buffers in multi-buffer path

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    i40e: xsk: fix xsk_buff_add_frag() error handling in Rx

Eric Dumazet <edumazet@kernel.org>
    tcp: rate limit receive queue collapsing

Filipe Manana <fdmanana@suse.com>
    btrfs: zstd: prevent leak of workspace below maximum level

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: fix possible UAF in wait_eb_writebacks()

Vijendar Mukunda <Vijendar.Mukunda@amd.com>
    ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler

Tyler Baker <tyler.baker@oss.qualcomm.com>
    ASoC: qcom: x1e80100: recreate the headset jack on card rebind

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix fast-path cancellation in gpiod_get_array()

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpiolib: fix GPIO descriptor leak in gpiod_get_array()

Jagmeet Randhawa <jagmeet.randhawa@intel.com>
    drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Vinay Belgaumkar <vinay.belgaumkar@intel.com>
    drm/xe: Access GT MMIO after pcode init

Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    drm/xe/guc: Protect timeout handling from device unplug

Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    drm/xe: Prevent VF memory IRQ from accessing a torn-down engine

Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
    drm/xe/pat: Return error from xe_pat_init_early() on unknown platform

Nickolai Zeldovich <nickolai@csail.mit.edu>
    sched/deadline: Fix this_bw on class change of a dying task

Christian Brauner <brauner@kernel.org>
    libfs: end offset readdir at positions past DIR_OFFSET_EOD

Long Zhao <longzhao@ambarella.com>
    gpio: regmap: free the irqchip if adding the irq domain fails

Xingyuan Mo <hdthky0@gmail.com>
    netfilter: nft_set_rbtree: check catchall_sync return before queue_done

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: set XDP metadata length on the page_pool RX path

Furong Xu <0x1207@gmail.com>
    net: stmmac: Switch to zero-copy in non-XDP RX path

Furong Xu <0x1207@gmail.com>
    net: stmmac: Unexport stmmac_rx_offset() from stmmac.h

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Shubhang Kaushik (Ampere) <sh@gentwo.org>
    sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Baochen Qiang <baochen.qiang@oss.qualcomm.com>
    wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it

Jia Jia <physicalmtea@gmail.com>
    vduse: avoid infinite loop when no affinity CPU is online

Timur Stukan <timur.stukan.linux@gmail.com>
    bonding: fix missing down path on speed/duplex failure after FAIL->UP

Shivam Madlani <shivammadlani5@gmail.com>
    ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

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

Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
    ASoC: rockchip: Standardize ASoC menu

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

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect LTK encryption with RCU

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect link keys during LTK derivation

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't move a MAP_FIXED address in arena_get_unmapped_area()

Daejun Park <daejun7.park@samsung.com>
    erofs: apply the stacked fs check to extra file-backed devices

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: fix XDP RX buffer DMA sync length

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: fix VLAN tag stripping on short and non-linear RX frames

Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
    net: stmmac: drop multi-buffer frames in XDP mode

James Hilliard <james.hilliard1@gmail.com>
    net: stmmac: take ownership of saved RX state at poll entry

James Calligeros <jcalligeros99@gmail.com>
    ASoC: tas2770: Configure transmit clock edge when setting DAI format

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let lwt_in progs call into IPv6 when it is disabled

Alexei Starovoitov <ast@kernel.org>
    bpf: Set a dst for test runs of lwt_in progs

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let bpf_arena_free_pages() see a half-set user range

James Hilliard <james.hilliard1@gmail.com>
    ptp: vclock: preserve missing hardware timestamps

Puranjay Mohan <puranjay@kernel.org>
    bpf: Drop percpu_counter from the htab element count

Filippo Falezza <effeffe99@gmail.com>
    wifi: ath10k: Stop unanswered temperature reads

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
    9p: fix kernel-doc warning for enum p9_session_flags

Barret Rhoden <brho@google.com>
    9p: treat read return values of 0 as EOF

Antony Antony <antony.antony@secunet.com>
    xfrm: state: exact mark/mask match for SPI-keyed control-plane SA lookups

Takashi Sakamoto <o-takashi@sakamocchi.jp>
    firewire: core: fix use-after-free in build_tree() error path

Jiayuan Chen <jiayuan.chen@linux.dev>
    bpf: Fix stale skb->csum in bpf_redirect_neigh()

Chris Mason <mason@kernel.org>
    lib/buildid: Limit the number of ELF notes per parse

Chris Mason <mason@kernel.org>
    lib/buildid: Check the file type before __kernel_read()

Chris Mason <mason@kernel.org>
    lib/buildid: Check the offset before __kernel_read()

Chris Mason <mason@kernel.org>
    lib/buildid: Check FMODE_READ before __kernel_read()

Chris Mason <mason@kernel.org>
    bpf: Reject kprobe_multi links on coming modules

Sebastian Andrzej Siewior <bigeasy@linutronix.de>
    bpf: Use RCU in all users of __module_text_address().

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

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: refuse the atomic attributes for lines that can sleep

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    gpio: avoid undersized array bitmap in get fastpath

Junyoung Jang <graypanda.inzag@gmail.com>
    tcp: do not BUG on an unreadable urgent byte

Björn Töpel <bjorn@kernel.org>
    bpf: Use the checked TCP header length in the syncookie helpers

Eric Dumazet <edumazet@google.com>
    tcp: annotate data-races around tp->rx_opt.user_mss

Geliang Tang <geliang@kernel.org>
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

Brad Fitzpatrick <bradfitz@tailscale.com>
    um: time-travel: don't use uninitialized fds from START ACK

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/guc: Reject a duplicate deregister-done G2H

Raag Jadav <raag.jadav@intel.com>
    drm/xe: Unplug the drm device on probe failure

Bommu Krishnaiah <krishnaiah.bommu@intel.com>
    drm/xe: Hold a fence reference while waiting for migration

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: use scnprintf() in the passthru device_path show

Nilay Shroff <nilay@linux.ibm.com>
    nvmet: introduce struct nvmet_passthru

Andrey Misiurov <amisiurov@cloudlinux.com>
    pfcp: drop packets until the device is initialised

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: read the flash back in read mode

Nikolay Aleksandrov <razor@blackwall.org>
    net: keep skbs that carry a socket out of gro_cells gro

Shay Drory <shayd@nvidia.com>
    net/mlx5e: TC, use the owner eswitch for encap neigh updates

Magnus Karlsson <magnus.karlsson@intel.com>
    xsk: parse Tx batches in packet units for all shared-UMEM pools

Anil Kaushik <anilkaushikwireless@gmail.com>
    genetlink: Reject joining multicast groups no family owns

Amir Tzin <amirtz@nvidia.com>
    net/mlx5: Fix left shift overflow calculating sf_bar_length

Jiayi Zhang <zhangjiayi1014@gmail.com>
    tap: do not take consumer_lock in tap_sock_destruct()

Andrew Stellman <astellman@stellman-greene.com>
    tipc: free the tunnel packets when failover tunnelling stops early

Kyuwon Cho <kyuwoncho18@gmail.com>
    vlan: drop the promisc/allmulti references on the real device on delete

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: skip walkers of other tables when a route leaves the tree

Ivan Vecera <ivecera@redhat.com>
    dpll: send the device delete notification on the last unregistration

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

Ian Rogers <irogers@google.com>
    watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops

Fengnan Chang <changfengnan@bytedance.com>
    iomap: disable I/O polling when direct I/O must wait

Hui Peng <benquike@gmail.com>
    can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
    ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

Avi Weiss <thnkslprpt@gmail.com>
    bpf: Prevent reopening BPF token inodes

Artemii Mashanov <ralerrdirsardx@gmail.com>
    net: mlx4_en: report the actual RX classification rule count

Ian Rogers <irogers@google.com>
    watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops

Ma Xinmeng <1564938642@qq.com>
    netfilter: nf_tables: only disable tables on a dormant transition

Florian Westphal <fw@strlen.de>
    netfilter: synproxy: fix double tsoff application in server ACK TSecr

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    netfilter: nft_synproxy: only handle pure SYN and ACK packets

Andrew Stellman <astellman@stellman-greene.com>
    nvme-fc: initialize result on transport failure

Tuo Li <islituo@gmail.com>
    drm/panthor: Fix NULL pointer dereference in sync signal cleanup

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
    gpio: sifive: Unregister the GPIO chip on unbind

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: sifive: use new generic GPIO chip API

Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
    gpio: generic: add new generic GPIO chip API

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

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Give GC list nodes their own storage

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: mxc: Register syscore callbacks after the platform driver

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: compute the rekeying delay without wrapping

Ryan Prinz <rc4d5a@protonmail.com>
    ieee802154: 6lowpan: validate fragment offset against datagram size

FUJITA Tomonori <fujita.tomonori@gmail.com>
    net: tn40xx: terminate the PHY software node property array

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit

Jakub Kicinski <kuba@kernel.org>
    iavf: don't unintentionally switch to symmetric RSS hash

Jakub Kicinski <kuba@kernel.org>
    ice: don't unintentionally switch to symmetric RSS hash

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()

Ian Rogers <irogers@google.com>
    net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Shashank Mohan Jain <jain.sm@gmail.com>
    ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Fernando Fernandez Mancera <fmancera@suse.de>
    netfilter: synproxy: prevent unbounded recursion in transmit path

Daniel Machon <daniel.machon@microchip.com>
    net: lan966x: return an error for XDP frames that are not queued

Daniel Machon <daniel.machon@microchip.com>
    net: lan966x: use a dedicated device for DMA operations

Christian Brauner <brauner@kernel.org>
    ext4: don't use the kiocb after a direct read was queued

Oleg Nesterov <oleg@redhat.com>
    signal: fix lockup in complete_signal() racing with mt exec

Filipe Manana <fdmanana@suse.com>
    btrfs: fix return value to report partial success for direct IO writes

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

Lee Keon-Hyeong <leegun25@proton.me>
    mac802154: look up children by extended address

Lee Keon-Hyeong <leegun25@proton.me>
    mac802154: free a replaced child

Aryan Arora <aryanarora.w1@gmail.com>
    mac802154: Cancel scan work synchronously during hardware teardown

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate a PA sync nobody accepts

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Don't keep the handle of a failed PA sync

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

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK

Zheng Shuhao <viennaoffh@gmail.com>
    Bluetooth: hci_sync: invoke destroy callbacks outside lock

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_sync: Don't make a periodic advertising set connectable

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Don't report a cancelled PA sync as failed

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys

Rosen Penev <rosenp@gmail.com>
    drm/mediatek: Simplify mtk_crtc allocation

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Hou Tao <houtao1@huawei.com>
    nvme-pci: handle the missed doorbell write due to passthrough req

Shuai Liu <847807867@qq.com>
    mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
    virtio_balloon: drain update works on probe error paths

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

Karl Mehltretter <kmehltretter@gmail.com>
    media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep old state references until migration deletion completes

Kyle Zeng <kylebot@openai.com>
    xfrm: serialize SA activation with state deletion

Chris Mason <mason@kernel.org>
    lsm: put the copy up creds when an LSM hook fails

Jiwoo Kim <arpe1618@gmail.com>
    futex: Don't check lock_ptr of an unqueued requeue-PI waiter

Matheus Barbosa <matheus.barbosa@toradex.com>
    ASoC: nau8822: reprogram PLL after it has been disabled

Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
    ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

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

Mario Limonciello <mario.limonciello@amd.com>
    ACPI: utils: Ignore leading root scope prefix in string _UID match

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
    mm: flush stale TLB entries before installing a CoW'ed folio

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

Hungyu Lin <dennylin0707@gmail.com>
    net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: validate the LBA format count of a passthrough namespace

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: fix the CSTS state iteration in debugfs

Weiming Shi <bestswngs@gmail.com>
    nvmet-tcp: reserve connect header digest and align PDUs

Guixin Liu <kanie@linux.alibaba.com>
    nvmet-fc: clear the DMA address of the fod that failed mapping

Andrew Morton <akpm@linux-foundation.org>
    ocfs2: unregister the JBD2 shrinker before journal shutdown

Zijie Zhao <zzjas98@gmail.com>
    ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

Elkin Cruz <elkin@google.com>
    phonet: fix use-after-free in can_respond()

Jure Rebernik <jure.rebernik@luxonis.com>
    r8169: clear RxOverflow before unmasking interrupts

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()

Chris Mason <mason@kernel.org>
    tcp: do not pass a BPF reqsk to an MPTCP listener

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

Michael S. Tsirkin <mst@redhat.com>
    vhost: reject used ring batches larger than the ring

Parmjot Singh <parmjotsinghrobot@gmail.com>
    ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

Donggeun Yoo <donggeunyoo.kernel@gmail.com>
    userfaultfd: clear the inherited uffd bit in move_swap_pte()

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: TEE: Synchronize session lifetime

Hengyu Liang <hengyul@cs.unc.edu>
    ALSA: pcm: oss: Refine slave hw_params after setting format

Arun Iyengar <aiyengar1990@gmail.com>
    net: stmmac: drop the rest of the frame when napi_build_skb() fails

Nicholas E. Andrade <sdnick484@gmail.com>
    ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert path_consumed to mount charset units

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: fix double conversion of DFS path in setup_dfs_ref()

Paulo Alcantara <pc@manguebit.com>
    smb: client: don't trust DFSREF_STORAGE_SERVER bit

Paulo Alcantara <pc@manguebit.com>
    smb: client: optimize referral walk on failed link targets

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Fix false success return in process_system_preds()

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry on unmount from persistent handle reopen

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: sysfs: Propagate runtime PM resume errors

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Yingjie Wang <1075151112@qq.com>
    nvme: avoid wrapping admin_timeout and io_timeout

Easwar Hariharan <eahariha@linux.microsoft.com>
    nvme: convert timeouts to secs_to_jiffies()

Umang Pokhriyal <umangpokhriyall@gmail.com>
    userfaultfd: validate the whole range before changing write protection

Mike Rapoport (Microsoft) <rppt@kernel.org>
    userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Guobin Zhang <guobin.zhang@intel.com>
    riscv: signal: protect regs->status RMW from concurrent preemption

Marek Szyprowski <m.szyprowski@samsung.com>
    riscv: mm: reserve the DTB before scanning reserved memory

Amit Machhiwal <amachhiw@linux.ibm.com>
    ring-buffer: Do not check si_mem_available() before deferred init completes

David Hildenbrand (Arm) <david@kernel.org>
    mm/memfd: handle GUP pins more reliably when write-sealing

Shivank Garg <shivankg@amd.com>
    mm: use folio_expected_ref_count() helper for reference counting

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Günther Noack <gnoack3000@gmail.com>
    landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: update internal warning and bug_on code

Liam R. Howlett <Liam.Howlett@oracle.com>
    testing/radix-tree/maple: Hack around kfree_rcu not existing

Vlastimil Babka <vbabka@suse.cz>
    tools/testing: include maple-shim.c in maple.c

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Chen, Junjia <junjia.chen@intel.com>
    drm/xe: Unwrap sync fences before adding them as job dependencies

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: reserve cursor MOBs before unpinning them

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Rebuild the V3D interrupt mask on every power transition

Guangshuo Li <lgs201920130244@gmail.com>
    RDMA/irdma: avoid use-after-free in icrdma_remove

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
    io_uring/net: don't count the buffers of a send bundle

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
    io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put

Chris Mason <mason@kernel.org>
    io_uring/net: don't copy msg_name on a recvmsg retry

Louis Thiery <thiery.louis@gmail.com>
    io_uring/net: don't charge the folio offset to truesize for managed frags

Eric Dumazet <edumazet@kernel.org>
    ipv6: gro: limit the number of extension headers

Daniel Borkmann <daniel@iogearbox.net>
    ipv6: Implement limits on extension header parsing

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry and inode on unmount from late oplock break

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: fail SMB2 responses with a bad signature

ozgun kultekin <ozgunkultekin@gmail.com>
    smb: client: do not let the server grow a write subrequest

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/vma: undo userfaultfd unmap preparation when unmapping fails

Zi Yan <ziy@nvidia.com>
    mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()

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

Aleksandr Loktionov <aleksandr.loktionov@intel.com>
    i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Filip Balluch <fballuch@redhat.com>
    i40e: fix freeing of TX rings on RX allocation failure

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate backup buffer size in command buffer processing

Tanuj Sharma <ertanuj96@gmail.com>
    net: rose: fix OOB read in CCITT facility parsing

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: count the length byte when checking the facilities length

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: test the length before the next byte in the facility loops

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Complete async page flips from an ordered workqueue

Matthew Brost <matthew.brost@intel.com>
    drm: Simplify drmm_alloc_ordered_workqueue return

Louis Chauvet <louis.chauvet@bootlin.com>
    drm/managed: Add DRM-managed alloc_ordered_workqueue

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Drop BO usecnt before releasing the old FB

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Remove BOs seqnos

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Use DMA Resv to implement VC4 wait BO IOCTL

Wentao Liang <vulab@iscas.ac.cn>
    drm/vc4: Fix firmware reference leak in vc4_hvs_bind()

Davey Hughes <davidralphhughes@gmail.com>
    drm/amd/display: Keep FreeSync flip timing across plane resets

Fei Yu <fei.yu@intel.com>
    drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Sanjay Yadav <sanjay.kumar.yadav@intel.com>
    drm/xe/query: Use ordered clock reads for engine cycles cpu_delta

Joe Finzel <joe@sudmix.de>
    drm/nouveau/gsp: only handle GSP interrupts routed to the host

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/display: Flush the fbdev frontbuffer

Thomas Zimmermann <tzimmermann@suse.de>
    drm/i915/display: fbdev: Move custom restore code to new callback

David Thompson <davthompson@nvidia.com>
    gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

Breno Leitao <leitao@debian.org>
    fgraph: Do not mark index 0 in every shadow stack frame

Vineet Gupta <vineet.gupta@linux.dev>
    fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Steven Rostedt <rostedt@goodmis.org>
    fgraph: Give ret_stack its own kmem cache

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
    KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()

Sean Christopherson <seanjc@google.com>
    KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event channel

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield

Kyle Zeng <kylebot@openai.com>
    KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding

Kyle Zeng <kylebot@openai.com>
    LoongArch: KVM: Flush TLBs *before* dropping mmu_lock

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

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Sasha Levin <sashal@kernel.org>
    Revert "mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()"

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: synchronize DH-CHAP secret removal

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Amaan Cheval <amaan.cheval@gmail.com>
    gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-auth: store the DH-CHAP key offset instead of hardcoding it

Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
    drm/amdgpu: clear the entire mapping when partially unmapping

Jeff Layton <jlayton@kernel.org>
    nfsd: fix FL_SLEEP being set unconditionally for all LOCK types

Benjamin Coddington <bcodding@redhat.com>
    NLM/NFSD: Fix lock notifications for async-capable filesystems

Benjamin Coddington <bcodding@redhat.com>
    gfs2/ocfs2: set FOP_ASYNC_LOCK

Benjamin Coddington <bcodding@redhat.com>
    fs: Introduce FOP_ASYNC_LOCK

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: answer a packet on a logical channel we do not know


-------------

Diffstat:

 Documentation/arch/arm64/silicon-errata.rst        |   8 +
 .../devicetree/bindings/watchdog/arm,sp805.yaml    |   1 +
 Documentation/filesystems/9p.rst                   |   2 +-
 Documentation/networking/kcm.rst                   |   3 +
 .../networking/net_cachelines/tcp_sock.rst         |   1 +
 Makefile                                           |   4 +-
 arch/arm/configs/multi_v7_defconfig                |   1 -
 arch/arm64/Kconfig                                 |  12 +-
 arch/arm64/configs/defconfig                       |   1 -
 arch/arm64/include/asm/cputype.h                   |   4 +
 arch/arm64/kernel/cpu_errata.c                     |   8 +
 arch/arm64/kvm/vgic/vgic-its.c                     |  19 +-
 arch/arm64/kvm/vgic/vgic.c                         | 170 +++++-----
 arch/arm64/net/bpf_jit_comp.c                      |   7 +
 arch/loongarch/kvm/mmu.c                           |  12 +-
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/riscv/include/asm/switch_to.h                 |  30 +-
 arch/riscv/include/asm/vector.h                    |   2 +
 arch/riscv/kernel/kernel_mode_fpu.c                |   4 +-
 arch/riscv/kernel/signal.c                         |   2 +
 arch/riscv/mm/init.c                               |  14 +-
 arch/s390/kernel/cert_store.c                      |  31 +-
 arch/um/kernel/time.c                              |  16 +-
 arch/x86/kernel/cpu/hygon.c                        |   3 +
 arch/x86/kernel/cpu/resctrl/monitor.c              |   1 +
 arch/x86/kernel/fpu/core.c                         |  37 ++-
 arch/x86/kvm/lapic.c                               |  79 +++--
 arch/x86/kvm/mmu/mmu.c                             |  49 ++-
 arch/x86/kvm/vmx/vmx.c                             |   5 +-
 arch/x86/kvm/x86.c                                 |   2 +-
 arch/x86/kvm/xen.c                                 |   7 +-
 arch/x86/platform/efi/efi.c                        |  34 ++
 arch/x86/platform/efi/quirks.c                     |   1 +
 block/blk-mq-sched.c                               |   5 +-
 drivers/acpi/device_pm.c                           |  73 +----
 drivers/acpi/glue.c                                |   8 +-
 drivers/acpi/scan.c                                |  40 +--
 drivers/ata/libata-core.c                          |   1 +
 drivers/block/virtio_blk.c                         |  31 +-
 drivers/block/xen-blkback/xenbus.c                 |   9 +
 drivers/char/virtio_console.c                      |   9 +-
 drivers/cpufreq/cpufreq.c                          | 243 ++++++++-------
 drivers/cpufreq/intel_pstate.c                     |  14 +
 drivers/dpll/dpll_core.c                           |   4 +-
 drivers/firewire/core-topology.c                   |   2 +-
 drivers/firmware/arm_ffa/driver.c                  |   4 +-
 drivers/firmware/arm_scmi/transports/mailbox.c     |   7 +-
 drivers/firmware/efi/libstub/efistub.h             |   8 +-
 drivers/firmware/efi/libstub/tpm.c                 |   2 +-
 drivers/firmware/efi/libstub/x86-stub.c            |   6 +-
 drivers/gpio/gpio-brcmstb.c                        |   6 +-
 drivers/gpio/gpio-davinci.c                        |   5 +-
 drivers/gpio/gpio-em.c                             |   4 +-
 drivers/gpio/gpio-grgpio.c                         |   5 +-
 drivers/gpio/gpio-loongson.c                       |   2 +-
 drivers/gpio/gpio-lpc18xx.c                        |   8 +-
 drivers/gpio/gpio-mlxbf2.c                         |  29 +-
 drivers/gpio/gpio-mvebu.c                          |   4 +-
 drivers/gpio/gpio-mxc.c                            |  13 +-
 drivers/gpio/gpio-mxs.c                            |   4 +-
 drivers/gpio/gpio-pxa.c                            |  26 +-
 drivers/gpio/gpio-regmap.c                         |   5 +
 drivers/gpio/gpio-rockchip.c                       |   4 +-
 drivers/gpio/gpio-sa1100.c                         |   2 +-
 drivers/gpio/gpio-sifive.c                         |  73 ++---
 drivers/gpio/gpio-sodaville.c                      |   4 +-
 drivers/gpio/gpio-tb10x.c                          |   5 +-
 drivers/gpio/gpio-twl4030.c                        |   5 +-
 drivers/gpio/gpio-virtuser.c                       |  33 ++
 drivers/gpio/gpio-xlp.c                            |   2 +-
 drivers/gpio/gpiolib.c                             |  49 +--
 drivers/gpio/gpiolib.h                             |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   6 -
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   1 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   5 +-
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  26 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |  13 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  34 +-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/drm_fb_helper.c                    |   3 +
 drivers/gpu/drm/drm_managed.c                      |   8 +
 drivers/gpu/drm/drm_syncobj.c                      |  45 ++-
 drivers/gpu/drm/i915/display/intel_fbdev.c         |  21 +-
 drivers/gpu/drm/i915/display/intel_psr.c           |  43 +--
 drivers/gpu/drm/mediatek/mtk_crtc.c                |  29 +-
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  20 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   9 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   2 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 .../gpu/drm/nouveau/include/nvkm/engine/falcon.h   |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/r535.c     |   4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c    |   1 +
 drivers/gpu/drm/panthor/panthor_drv.c              |   4 +-
 drivers/gpu/drm/scheduler/sched_entity.c           |  10 +-
 drivers/gpu/drm/vc4/vc4_crtc.c                     | 143 ++++-----
 drivers/gpu/drm/vc4/vc4_drv.h                      |  33 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |  84 +----
 drivers/gpu/drm/vc4/vc4_hvs.c                      |  12 +-
 drivers/gpu/drm/vc4/vc4_irq.c                      |  37 ++-
 drivers/gpu/drm/vc4/vc4_validate.c                 |  11 -
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            |   8 +
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   7 +
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c             |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c       |   2 +-
 drivers/gpu/drm/xe/xe_device.c                     |  13 +-
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  72 +++--
 drivers/gpu/drm/xe/xe_hw_engine.c                  |  17 +-
 drivers/gpu/drm/xe/xe_hwmon.c                      |  24 +-
 drivers/gpu/drm/xe/xe_hwmon.h                      |   2 +
 drivers/gpu/drm/xe/xe_memirq.c                     |   3 +
 drivers/gpu/drm/xe/xe_migrate.c                    |  12 +-
 drivers/gpu/drm/xe/xe_pat.c                        |  12 +-
 drivers/gpu/drm/xe/xe_pat.h                        |   4 +-
 drivers/gpu/drm/xe/xe_pm.c                         |  22 +-
 drivers/gpu/drm/xe/xe_query.c                      |   6 +-
 drivers/gpu/drm/xe/xe_sync.c                       |  33 +-
 drivers/hid/hid-logitech-hidpp.c                   |  15 +-
 drivers/hwmon/nct6775-core.c                       |   6 +
 drivers/infiniband/hw/irdma/main.c                 |   3 +-
 drivers/input/joystick/xpad.c                      |   4 +
 drivers/input/mouse/elan_i2c_core.c                |   3 +-
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/irqchip/irq-gic-v3-its.c                   |   3 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |  88 +++---
 drivers/misc/mei/hw-me-regs.h                      |   1 +
 drivers/misc/mei/pci-me.c                          |   1 +
 drivers/mtd/nand/raw/nand_samsung.c                |   6 +-
 drivers/net/bonding/bond_main.c                    |  63 ++--
 drivers/net/can/dev/netlink.c                      |   4 +-
 drivers/net/dsa/b53/b53_common.c                   |  16 +-
 drivers/net/dsa/mv88e6xxx/chip.c                   |   2 +-
 drivers/net/ethernet/adaptec/starfire.c            |   6 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  21 --
 .../chelsio/inline_crypto/chtls/chtls_cm.c         |   6 +-
 .../chelsio/inline_crypto/chtls/chtls_cm.h         |   2 +-
 drivers/net/ethernet/google/gve/gve.h              |   4 +-
 drivers/net/ethernet/google/gve/gve_main.c         | 151 ++++++---
 drivers/net/ethernet/google/gve/gve_rx.c           |   8 +-
 drivers/net/ethernet/google/gve/gve_rx_dqo.c       |   4 +-
 drivers/net/ethernet/google/gve/gve_tx_dqo.c       |   3 -
 drivers/net/ethernet/google/gve/gve_utils.c        |  12 +-
 drivers/net/ethernet/google/gve/gve_utils.h        |   2 +-
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c     |   9 +-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c         |  24 +-
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c     |   3 +-
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |   9 +-
 drivers/net/ethernet/intel/ice/ice_txrx.c          |   3 -
 drivers/net/ethernet/intel/ice/ice_xsk.c           |  33 +-
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c         |  42 +--
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/neigh.c |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   7 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   |  86 +++--
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         |  41 ++-
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  20 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |  10 +
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   3 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |  75 +----
 .../net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c |  10 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h  |  14 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |  42 ++-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |   2 +-
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c     |   4 +-
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |  34 +-
 .../net/ethernet/microchip/lan966x/lan966x_main.c  |  16 +
 .../net/ethernet/microchip/lan966x/lan966x_main.h  |  10 +
 drivers/net/ethernet/microsoft/mana/mana_bpf.c     |   9 +-
 drivers/net/ethernet/microsoft/mana/mana_en.c      |  11 +-
 drivers/net/ethernet/realtek/r8169_main.c          |  13 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwmac1000_dma.c    |   8 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   9 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 219 ++++++++-----
 drivers/net/ethernet/tehuti/tn40.h                 |   1 -
 drivers/net/ethernet/tehuti/tn40_mdio.c            |  14 +-
 drivers/net/pfcp.c                                 |   2 +-
 drivers/net/tap.c                                  |   6 +-
 drivers/net/wireless/ath/ath10k/core.c             |   1 +
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 +
 drivers/net/wireless/ath/ath12k/mac.c              |  27 ++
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
 drivers/nvme/target/auth.c                         |  81 +++--
 drivers/nvme/target/configfs.c                     |  90 +++++-
 drivers/nvme/target/core.c                         |  12 +-
 drivers/nvme/target/debugfs.c                      |   9 +-
 drivers/nvme/target/fc.c                           |  15 +-
 drivers/nvme/target/loop.c                         |   2 +-
 drivers/nvme/target/nvmet.h                        |  36 ++-
 drivers/nvme/target/passthru.c                     |  57 ++--
 drivers/nvme/target/tcp.c                          |  15 +-
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/pmdomain/rockchip/pm-domains.c             |   2 +-
 drivers/power/supply/power_supply_core.c           |   6 +-
 drivers/ptp/ptp_vclock.c                           |   2 +
 drivers/spi/spi-tegra210-quad.c                    |  13 +
 drivers/target/target_core_sbc.c                   |   6 +
 drivers/ufs/core/ufs-debugfs.c                     |   8 +-
 drivers/ufs/core/ufs-hwmon.c                       |  12 +-
 drivers/ufs/core/ufs-sysfs.c                       |  47 ++-
 drivers/ufs/host/ufs-mediatek.c                    |  11 +-
 drivers/usb/cdns3/cdns3-imx.c                      |   8 +
 drivers/usb/class/cdc-acm.c                        |  12 +
 drivers/usb/dwc2/core.h                            |   1 +
 drivers/usb/dwc2/gadget.c                          |  21 +-
 drivers/usb/dwc2/hcd.c                             |  15 +
 drivers/usb/dwc3/dwc3-am62.c                       |   4 +-
 drivers/usb/gadget/composite.c                     |   4 +-
 drivers/usb/gadget/function/f_fs.c                 |  10 +-
 drivers/usb/gadget/function/f_tcm.c                |   3 +-
 drivers/usb/gadget/function/u_ether.c              |  84 ++---
 drivers/usb/gadget/legacy/inode.c                  |   1 +
 drivers/usb/gadget/udc/bdc/bdc_udc.c               |   3 +-
 drivers/usb/gadget/udc/pch_udc.c                   |  26 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   8 +-
 drivers/usb/host/ehci-orion.c                      |   6 +-
 drivers/usb/host/oxu210hp-hcd.c                    |  23 +-
 drivers/usb/isp1760/isp1760-hcd.c                  |  11 +
 drivers/usb/renesas_usbhs/mod_host.c               |   7 +
 drivers/usb/storage/ene_ub6250.c                   | 110 ++++---
 drivers/usb/storage/onetouch.c                     |   8 +-
 drivers/usb/storage/scsiglue.c                     |   4 +
 drivers/usb/storage/shuttle_usbat.c                |   4 +-
 drivers/usb/storage/transport.c                    |  31 +-
 drivers/usb/storage/transport.h                    |   5 +
 drivers/usb/storage/unusual_ene_ub6250.h           |   2 +-
 drivers/usb/typec/anx7411.c                        |   2 +-
 drivers/usb/typec/class.c                          |   2 +-
 drivers/usb/usbip/vhci_rx.c                        |   1 +
 drivers/usb/usbip/vudc_tx.c                        |   2 +-
 drivers/vdpa/vdpa_user/vduse_dev.c                 |  16 +-
 drivers/vhost/scsi.c                               | 113 +++----
 drivers/vhost/vhost.c                              |   5 +
 drivers/video/fbdev/core/fbcon.c                   |  41 ++-
 drivers/video/fbdev/core/fbcon.h                   |   1 +
 drivers/virtio/virtio.c                            |   4 +-
 drivers/virtio/virtio_balloon.c                    |  22 +-
 drivers/virtio/virtio_ring.c                       |  12 +-
 drivers/watchdog/arm_smc_wdt.c                     |   2 +
 drivers/watchdog/bd96801_wdt.c                     |   1 +
 drivers/watchdog/ebc-c384_wdt.c                    |   1 +
 drivers/watchdog/max77620_wdt.c                    |   1 +
 drivers/watchdog/meson_gxbb_wdt.c                  |   1 +
 drivers/watchdog/npcm_wdt.c                        |  17 +-
 drivers/watchdog/sbsa_gwdt.c                       |  30 +-
 drivers/watchdog/sp805_wdt.c                       |  17 +-
 drivers/xen/events/events_base.c                   |  11 +-
 drivers/xen/xen-pciback/conf_space.c               |  15 +-
 fs/9p/v9fs.h                                       |  26 +-
 fs/9p/vfs_addr.c                                   |   3 +
 fs/btrfs/bio.c                                     |  36 ++-
 fs/btrfs/direct-io.c                               |  24 +-
 fs/btrfs/disk-io.c                                 |  13 +
 fs/btrfs/extent_io.c                               |   2 +-
 fs/btrfs/file-item.c                               |  19 +-
 fs/btrfs/file-item.h                               |   2 +-
 fs/btrfs/ioctl.c                                   |   8 +-
 fs/btrfs/reflink.c                                 |  15 +-
 fs/btrfs/transaction.c                             |   9 +-
 fs/btrfs/zoned.c                                   |  36 ++-
 fs/btrfs/zoned.h                                   |   6 +-
 fs/btrfs/zstd.c                                    |  11 +-
 fs/erofs/super.c                                   |  18 +-
 fs/ext4/file.c                                     |   6 +-
 fs/fuse/file.c                                     |   4 +
 fs/gfs2/file.c                                     |   2 +
 fs/hugetlbfs/inode.c                               |  18 +-
 fs/iomap/direct-io.c                               |   3 +
 fs/jbd2/journal.c                                  |  17 +-
 fs/kernfs/file.c                                   |  10 +-
 fs/libfs.c                                         |   2 +-
 fs/lockd/svclock.c                                 |   7 +-
 fs/nfs/inode.c                                     |  54 +++-
 fs/nfs/nfs4proc.c                                  |  21 +-
 fs/nfsd/nfs4callback.c                             |  88 +++---
 fs/nfsd/nfs4state.c                                |  20 +-
 fs/nfsd/state.h                                    |   2 +-
 fs/nfsd/trace.h                                    |   2 +-
 fs/ntfs3/attrib.c                                  |   6 +
 fs/ocfs2/file.c                                    |   2 +
 fs/ocfs2/journal.c                                 |   1 +
 fs/ocfs2/quota_local.c                             |  13 +-
 fs/smb/client/cifsfs.c                             |  10 +-
 fs/smb/client/dfs.c                                | 168 ++++++----
 fs/smb/client/dfs.h                                |  44 ++-
 fs/smb/client/file.c                               |   9 +
 fs/smb/client/misc.c                               |   6 +-
 fs/smb/client/smb2pdu.c                            |  26 +-
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/transport.c                          |   8 +
 fs/userfaultfd.c                                   |  19 ++
 fs/xfs/xfs_bmap_util.c                             |  60 ++--
 include/acpi/acpi_bus.h                            |  14 +-
 include/asm-generic/tlb.h                          |   6 +-
 include/drm/drm_fb_helper.h                        |  13 +
 include/drm/drm_managed.h                          |  23 ++
 include/linux/bpf.h                                |  23 ++
 include/linux/btf.h                                |   1 +
 include/linux/cpufreq.h                            |  10 +-
 include/linux/efi.h                                |   3 +
 include/linux/filelock.h                           |   5 +
 include/linux/fs.h                                 |   2 +
 include/linux/gpio/driver.h                        |   5 +-
 include/linux/gpio/generic.h                       | 120 +++++++
 include/linux/if_vlan.h                            |   2 +
 include/linux/initrd.h                             |   2 +
 include/linux/io_uring_types.h                     |  15 +-
 include/linux/ipv6.h                               |   1 -
 include/linux/jbd2.h                               |   1 +
 include/linux/kernfs.h                             |   2 +-
 include/linux/maple_tree.h                         |  48 +--
 include/linux/mroute_base.h                        |   2 +
 include/linux/netlink.h                            |   3 +
 include/linux/nfs_fs_sb.h                          |   1 +
 include/linux/ptp_clock_kernel.h                   |   2 +-
 include/linux/tcp.h                                |   5 +
 include/linux/trace_events.h                       |   2 +-
 include/linux/userfaultfd_k.h                      |   5 +
 include/net/af_unix.h                              |   6 +-
 include/net/bluetooth/hci.h                        |   2 +
 include/net/bluetooth/hci_core.h                   |   1 +
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/l2cap.h                      |   5 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/dropreason-core.h                      |   6 +
 include/net/esp.h                                  |  51 +++
 include/net/gso.h                                  |  33 ++
 include/net/inet_common.h                          |   2 +-
 include/net/inet_connection_sock.h                 |   5 +-
 include/net/ip_vs.h                                |   1 -
 include/net/ipv6.h                                 |  80 +----
 include/net/mana/mana.h                            |   5 +-
 include/net/rose.h                                 |   1 +
 include/net/sock.h                                 |   1 +
 include/net/tcp.h                                  |  17 +-
 include/net/tls.h                                  |   1 +
 include/net/xfrm.h                                 |  17 +-
 include/trace/events/btrfs.h                       |   2 +-
 include/uapi/linux/net_dropmon.h                   |   2 +
 init/initramfs.c                                   |  10 +
 init/main.c                                        |   8 +-
 io_uring/cancel.c                                  |   3 +
 io_uring/filetable.c                               |   3 +
 io_uring/io_uring.c                                |  50 +--
 io_uring/kbuf.c                                    |   3 +
 io_uring/net.c                                     |  27 +-
 io_uring/register.c                                |   2 +
 io_uring/tctx.c                                    |  13 +-
 io_uring/timeout.c                                 |  87 +++---
 kernel/bpf/arena.c                                 |  19 +-
 kernel/bpf/bpf_struct_ops.c                        |   1 +
 kernel/bpf/btf.c                                   |  26 +-
 kernel/bpf/cgroup.c                                |  17 +
 kernel/bpf/core.c                                  |  28 +-
 kernel/bpf/hashtab.c                               |  64 ++--
 kernel/bpf/helpers.c                               |  24 +-
 kernel/bpf/inode.c                                 |   5 +
 kernel/bpf/syscall.c                               |  18 ++
 kernel/bpf/token.c                                 |   1 -
 kernel/bpf/verifier.c                              | 191 +++++++-----
 kernel/cgroup/cgroup.c                             |  29 +-
 kernel/cgroup/cpuset.c                             |  11 +-
 kernel/dma/pool.c                                  |  11 +-
 kernel/dma/swiotlb.c                               |  15 +-
 kernel/fork.c                                      |  15 +-
 kernel/futex/requeue.c                             |  11 +-
 kernel/kprobes.c                                   |   8 +-
 kernel/sched/core.c                                |  45 ++-
 kernel/sched/deadline.c                            |   2 +-
 kernel/sched/ext.c                                 |  70 +++--
 kernel/signal.c                                    |   3 +-
 kernel/trace/bpf_trace.c                           | 136 +++-----
 kernel/trace/fgraph.c                              |  78 +++--
 kernel/trace/ring_buffer.c                         |  11 +-
 kernel/trace/trace.c                               |  11 +-
 kernel/trace/trace.h                               |  18 +-
 kernel/trace/trace_events.c                        |   2 +-
 kernel/trace/trace_events_filter.c                 |  36 +--
 kernel/trace/trace_events_hist.c                   |  11 +-
 kernel/trace/trace_events_trigger.c                |   5 +-
 kernel/trace/trace_recursion_record.c              |   2 +-
 kernel/user_namespace.c                            |   9 +
 kernel/workqueue.c                                 |  14 +-
 lib/bootconfig.c                                   |  17 +-
 lib/buildid.c                                      |  37 ++-
 mm/huge_memory.c                                   |  32 +-
 mm/hugetlb.c                                       |  21 +-
 mm/internal.h                                      |   1 +
 mm/memfd.c                                         |  10 +-
 mm/memory.c                                        |   6 +
 mm/mmap.c                                          |   4 +
 mm/mmu_gather.c                                    |   2 -
 mm/page_alloc.c                                    |  26 +-
 mm/page_owner.c                                    |  10 +-
 mm/userfaultfd.c                                   |  42 ++-
 mm/vma.c                                           |  14 +-
 net/8021q/vlan_dev.c                               |  10 +
 net/ax25/af_ax25.c                                 |  38 ++-
 net/bluetooth/hci_conn.c                           |  17 +-
 net/bluetooth/hci_debugfs.c                        |  32 +-
 net/bluetooth/hci_event.c                          |  33 +-
 net/bluetooth/hci_sync.c                           | 346 ++++++++++++++++-----
 net/bluetooth/l2cap_core.c                         |  41 ++-
 net/bluetooth/l2cap_sock.c                         |  18 +-
 net/bluetooth/mgmt.c                               |  29 +-
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 ++
 net/bluetooth/rfcomm/sock.c                        |  41 ++-
 net/bluetooth/rfcomm/tty.c                         |  55 ++--
 net/bluetooth/smp.c                                |  56 +++-
 net/bpf/test_run.c                                 |   3 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |  16 +-
 net/can/j1939/socket.c                             |   2 +-
 net/core/bpf_sk_storage.c                          |   4 +
 net/core/dev.c                                     |  10 +-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |  24 +-
 net/core/gro.c                                     |   2 -
 net/core/gro_cells.c                               |   3 +-
 net/core/skbuff.c                                  |  12 +-
 net/core/skmsg.c                                   |  12 +-
 net/core/sock.c                                    |   9 +-
 net/core/sock_map.c                                |   4 +-
 net/core/sock_reuseport.c                          |   3 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ipv4/af_inet.c                                 |  10 +-
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/inet_connection_sock.c                    |   7 +
 net/ipv4/ipmr.c                                    | 100 +++---
 net/ipv4/raw.c                                     |  15 +-
 net/ipv4/syncookies.c                              |   3 +-
 net/ipv4/tcp.c                                     |  46 ++-
 net/ipv4/tcp_ao.c                                  |  14 +-
 net/ipv4/tcp_cong.c                                |   6 +-
 net/ipv4/tcp_input.c                               |  69 ++--
 net/ipv4/tcp_ipv4.c                                |   9 +-
 net/ipv4/tcp_metrics.c                             |   8 +-
 net/ipv4/tcp_minisocks.c                           |  14 +-
 net/ipv4/tcp_offload.c                             |  10 +-
 net/ipv4/tcp_output.c                              |   6 +-
 net/ipv4/udp_offload.c                             |   5 +-
 net/ipv6/esp6.c                                    |   9 +
 net/ipv6/exthdrs_core.c                            |   7 +
 net/ipv6/ip6_fib.c                                 |   3 +
 net/ipv6/ip6_input.c                               |   5 +
 net/ipv6/ip6_offload.c                             |  41 +--
 net/ipv6/ip6_output.c                              |  22 +-
 net/ipv6/ip6_tunnel.c                              |   4 +
 net/ipv6/ip6mr.c                                   |  74 ++---
 net/ipv6/raw.c                                     |  15 +-
 net/ipv6/route.c                                   |  23 +-
 net/ipv6/syncookies.c                              |   3 +
 net/ipv6/sysctl_net_ipv6.c                         |  49 ++-
 net/ipv6/tcp_ipv6.c                                |   4 +-
 net/ipv6/tcpv6_offload.c                           |  11 +-
 net/kcm/kcmsock.c                                  |  16 +-
 net/key/af_key.c                                   |   9 +-
 net/l2tp/l2tp_netlink.c                            |  10 +-
 net/mac802154/main.c                               |   2 +
 net/mac802154/scan.c                               |   6 +-
 net/mptcp/options.c                                |  19 +-
 net/mptcp/protocol.c                               |  26 +-
 net/mptcp/protocol.h                               |   6 +-
 net/mptcp/subflow.c                                |  30 +-
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/ipvs/ip_vs_conn.c                    | 120 +++----
 net/netfilter/ipvs/ip_vs_sync.c                    |   2 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_extend.c                |  31 +-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  39 ++-
 net/netfilter/nf_tables_api.c                      |   2 +-
 net/netfilter/nft_set_rbtree.c                     |   3 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/netlink/af_netlink.c                           |   6 +
 net/netlink/genetlink.c                            |   5 +-
 net/netrom/af_netrom.c                             |  39 ++-
 net/openvswitch/actions.c                          |  80 +++--
 net/packet/af_packet.c                             |  27 +-
 net/phonet/af_phonet.c                             |   4 +-
 net/rose/af_rose.c                                 |  42 ++-
 net/rose/rose_link.c                               |  32 ++
 net/rose/rose_route.c                              |  62 +++-
 net/rose/rose_subr.c                               |   9 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 +-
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
 net/xdp/xsk.c                                      |  20 +-
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_interface_bpf.c                      |  19 +-
 net/xfrm/xfrm_interface_core.c                     |  22 +-
 net/xfrm/xfrm_output.c                             |   5 +-
 net/xfrm/xfrm_policy.c                             |  57 ++--
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              |  59 +++-
 net/xfrm/xfrm_user.c                               |  28 +-
 security/keys/trusted-keys/trusted_tee.c           |  86 +++--
 security/landlock/errata/abi-4.h                   |  21 ++
 security/landlock/ruleset.h                        |  13 +-
 security/security.c                                |  14 +-
 security/selinux/hooks.c                           |   2 +
 security/selinux/xfrm.c                            |   3 +-
 sound/core/oss/pcm_oss.c                           |   3 +-
 sound/core/timer.c                                 |  50 ++-
 sound/pci/hda/patch_realtek.c                      |  21 +-
 sound/soc/amd/acp/acp-legacy-common.c              |   6 +-
 sound/soc/amd/ps/pci-ps.c                          |  16 +-
 sound/soc/amd/yc/acp6x-mach.c                      |   7 +
 sound/soc/codecs/aw88399.c                         |   2 +-
 sound/soc/codecs/nau8822.c                         |   2 +
 sound/soc/codecs/tas2770.c                         |   9 +
 sound/soc/codecs/tas2770.h                         |  10 +
 sound/soc/fsl/fsl_asrc_dma.c                       |   7 +
 sound/soc/qcom/qdsp6/audioreach.c                  |  10 +-
 sound/soc/qcom/x1e80100.c                          |  21 ++
 sound/soc/rockchip/Kconfig                         |  26 +-
 sound/usb/endpoint.c                               |   4 +-
 tools/bootconfig/main.c                            |  24 +-
 tools/lib/bpf/libbpf.c                             |  17 +-
 tools/testing/radix-tree/maple.c                   |  25 +-
 .../prog_tests/cgroup_skb_direct_packet_access.c   |  28 ++
 .../bpf/progs/cgroup_skb_direct_packet_access.c    |  15 +
 tools/testing/shared/maple-shared.h                |  44 +++
 tools/testing/shared/maple-shim.c                  |   6 +
 tools/testing/vma/vma_internal.h                   |   4 +
 tools/virtio/virtio-trace/trace-agent.c            |   2 +-
 tools/virtio/virtio_test.c                         |   2 +-
 virt/kvm/kvm_main.c                                |  57 +++-
 virt/kvm/kvm_mm.h                                  |   2 +
 virt/kvm/pfncache.c                                |  12 +
 565 files changed, 7197 insertions(+), 3583 deletions(-)


