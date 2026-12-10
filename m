Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910128;
	b=iqg1ZhSBhCdlnXx09aHsLT2P/ElvVQ9rtILsGImEiZQHcpdJECqkRsPt6N/aaIen/wwC
	 MciDDpCedhozrjZvUJywPAZ6j2NyHl2zRe7rkB/q4DXcCyaoSSlEJett9BpSTAwWWW5is
	 sdzQsQ/GXvtv2C6xHyo3YyW+lOa4+vgm92B/V+xSqDNYwE3npKQ+E1PaOhFk0SumpeJir
	 aJip0rkoMDSIuruMWs76bxowH4YfYo7uaZW53OpanqO9kkAvLm3t2app0YDK3hESgDcXZ
	 M6hwUKGf37NzX8bXTgo7LDp6Q3CANnYu3Ncs/UkZ5WRmKWKjXuOvRDKjAh358DHwXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=/9u8sBcrRSj7kVYVBUKO2b8qxAPGK6cHSa6HTuz0cDY=;
	b=DHnIPw1S30SO7Wq2Afm6z2oNpKFs5H0F9mvi7nhMC7F1anHrKFUASfckCijg34S5OrvL
	 CuBxJEl1q8n5+m+fPomAB6vBNJmceyK0EmUvlo7orqe1xaRvOOt/wOteLCojGFHMqY2Cj
	 G24BQE6BAq+VL96Z9YyNgyOeWNbaTzWwDKAzIbxuhlyRGkgizaHpnS92RrUfLnEa0yYl9
	 VH7HIQ3YR4Q9bNwvRVJjR8p4b5U7fg0l5jSuRwK8WDGvF2Nyq0skhWd/kiaD3FRmsjoRX
	 iHYW7hmXjm8zfpApm6j5TVgNxo24InzFZofgsS2JLbOprTINr0GjIVVY8kW8M0zEDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K79nIpr4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3337606A31A;
	Thu, 10 Dec 2026 13:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K79nIpr4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BF01F00A04;
	Thu, 10 Dec 2026 13:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910128;
	bh=/9u8sBcrRSj7kVYVBUKO2b8qxAPGK6cHSa6HTuz0cDY=;
	h=From:To:Cc:Subject:Date;
	b=K79nIpr4gsS3gYmxuxP0Fba0mbIU5NMt0eCN994i3e9jT8foYutT3JuPNdwd6NvYY
	 jNuwxSG0jOd2MrxbGlK+IBZ39b9glzMCMIXJf6JKMTyzAjHOX1N6+ZAMCvHxCTOpWo
	 juljRWUNcaDANm9huHMrUYiDmogzMMeGlRMKgCQw=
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
Subject: [PATCH 7.3 000/509] 7.3.9-rc1 review
Date: Thu, 10 Dec 2026 14:32:27 +0100
Message-ID: <20261210134023.226654407@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-7.3.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 7.3.9-rc1
X-KernelTest-Deadline: 2026-12-12T13:40+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 7.3.9 release.
There are 509 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 7.3.9-rc1

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Revert "USB: cdc-acm: refuse writes after disconnect"

KaFai Wan <kafai.wan@linux.dev>
    selftests/bpf: Skip compare_text subtest when stdout is not saved

Heikki Krogerus <heikki.krogerus@linux.intel.com>
    usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Haobo Cheng <i@4t.pw>
    usb: typec: mux: initialize orientation switch array

Josef Bacik <josef@toxicpanda.com>
    usb: typec: tcpm: don't wait for the VDM discovery work

Josef Bacik <josef@toxicpanda.com>
    usb: typec: mux: tusb1046: fix oops on accessory modes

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

David Collin <davidcollin899@gmail.com>
    usb: dwc3: host: fix props[] overflow when all quirks are enabled

David Collin <davidcollin899@gmail.com>
    usb: dwc3: host: fix dangling xhci pointer on init failure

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

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Josef Bacik <josef@toxicpanda.com>
    usb: gadget: f_fs: let the request keep its fence

Vasileios Almpanis <vasilisalmpanis@gmail.com>
    usb: gadget: pch_udc: don't call pch_udc_remove() from the probe error path

Kuen-Han Tsai <khtsai@google.com>
    usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Marek Szyprowski <m.szyprowski@samsung.com>
    usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit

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

Nhat Tran <nhat.tranminhk2@gmail.com>
    watchdog: core: Don't report time left for a stopped watchdog

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on passive TFO subflows becoming established

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: use sk instead of casting msk in check_fully_established()

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on subflows falling back at the handshake

Quanye Yang <quanyeyang@proton.me>
    mptcp: push pending data after a sendmsg copy fault

Chris Mason <mason@kernel.org>
    mptcp: leave an orphan's DATA_FIN to the worker

Chris Mason <mason@kernel.org>
    mptcp: initialize drop_req in subflow_init_req()

Dominik Maier <dmnk@google.com>
    mptcp: gate diag sequence counters on CAP_NET_ADMIN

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

Atish Patra <atishp@meta.com>
    x86/entry: Make SafeRET robust also against NMIs

Shance Luo <luoshance@hygon.cn>
    x86/CPU: Fix FPDSS on Hygon

Tina Zhang <zhang_wei@open-hieco.net>
    x86/cpu/hygon: Work around XSAVES Erratum 1386

Nicolas Brainez <nicolas@brainez.net>
    efistub/x86: Fix the size type of the Apple properties protocol

Ashish Kalra <ashish.kalra@amd.com>
    x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

Yazen Ghannam <yazen.ghannam@amd.com>
    x86/mce/amd: Fix bank lookup in amd_mce_usable_address()

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: composite: pass the validated interface index

Chris Mason <mason@kernel.org>
    sched_ext: Don't skip NONE tasks in sched_ext_dead()

Chris Mason <mason@kernel.org>
    ipv6: do not wait for a running gc in ip6_dst_gc()

Chris Mason <mason@kernel.org>
    bpf: Keep skb->transport_header for ESP offload

Chris Mason <mason@kernel.org>
    bpf: Don't use an unset inner transport header

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    scsi: target: iscsi: Run the Time2Retain handler in process context

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Andrii Tereshchenko <opensource@andrii.net>
    xfrm/compat: pass on the translated length of a socket policy

Sewook Seo <sewookseo@google.com>
    xfrm: check inner family via skb_dst for small_ipv6 DF clearing

Zihan Xi <zihanx@nebusec.ai>
    xfrm: espintcp: select receive path by skb protocol

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix IPv6 first-fragment protocol decode

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix selector matching for IPv6 atomic fragments

Zhiling Zou <zhilinz@nebusec.ai>
    xfrm: ipcomp: account full fragment pages in truesize

Andrii Tereshchenko <opensource@andrii.net>
    xfrm: iptfs: make room before copying a continuation in reassembly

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

Henry Martin <bsdhenrymartin@gmail.com>
    net: fix xfrm_state refcount underflow and leak in skb_ext COW

Jakub Sitnicki <jakub@cloudflare.com>
    net: Make skb_ext_put_mctp() idempotent

Jakub Sitnicki <jakub@cloudflare.com>
    net: Make skb_ext_put_sp() idempotent

Chris Down <chris@chrisdown.name>
    kho: don't release incoming bootmem areas when kho_init() fails

Kamalesh Babulal <kamalesh.babulal@oracle.com>
    kho: docs: fix scratch_phys debugfs cross-reference

Vineet Gupta <vineet.gupta@linux.dev>
    kbuild: move gcc's -Wconstant-logical-operand to W=2

Christian Brauner <brauner@kernel.org>
    net: don't leak pidfds through a short SO_PEERPIDFD optlen

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when copying skb frag references

Mani Tofigh <mt4022@columbia.edu>
    mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()

Zhijian Han <hanzhijian1991@gmail.com>
    mm: fix typos in various comments

Nhat Pham <nphamcs@gmail.com>
    mm/swap: publish cluster tables after reacquiring allocator locks

Kemeng Shi <shikemeng@huaweicloud.com>
    mm, swap: fix potential NULL dereference when trying a sleep table allocation

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: use NOFS when allocating while splitting folios

Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
    mm: use PFN_PHYS() in phys_mem_access_prot()

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: fix one-byte overflow in configfs string show callbacks

Chris Mason <mason@kernel.org>
    tcp: drain the queues of a listen() that fails

Eric Dumazet <edumazet@kernel.org>
    tcp: purge Fast Open RST queue when listen() fails

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Exclude alignment padding from bootconfig max size

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tools/bootconfig: Consolidate xbc_init() to error message wrapper

Chad Aldreda <ca@modelmiser.com>
    ptp: vmclock: keep the device state until the last file is closed

Jason Xing <kerneljasonxing@gmail.com>
    xsk: set network header on skb at generic transmit

Carlos Maiolino <cem@kernel.org>
    xfs: force all shared extent swap to use rmap shared path

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    nvme: reject a controller type change on reinitialization

Guoshuai Yang <yangguoshuai@gmail.com>
    xfrm: esp: reset outer TCP GSO metadata on espintcp input

Chris Down <chris@chrisdown.name>
    cgroup: Fix divide error on long fractions in cgroup_parse_float()

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    usb: storage: shuttle_usbat: set the ATA sector size at device init

Laurence Oberman <loberman@redhat.com>
    scsi: mpt3sas: Fix off-by-one in NVMe PRP list transfer size limit

yong liu <pkfxxxing@gmail.com>
    scsi: target: core: Disable protection processing for zero-block transfers

Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
    media: amd: isp4: hold buf_list_lock while sending buffers at stream start

Henry Martin <bsdhenrymartin@gmail.com>
    mm: report all-zero cachestat for DAX mappings

David Carlier <devnexen@gmail.com>
    tracing/filters: Fix glob matching on zero size string fields

Lee Jones <lee@kernel.org>
    tracing/histograms: Reject non-string fields for synthetic string fields

David Carlier <devnexen@gmail.com>
    tracing: Fix trace_event_file leak on read-only instances

Steven Rostedt <rostedt@goodmis.org>
    tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Steven Rostedt <rostedt@goodmis.org>
    tracing: Free all event filters after RCU synchronization

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Return EOF on empty readonly instances

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Fix deadlock and UAF when rmdir races with backup autoremove

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Hold file reference in splice buffer_ref

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Reject backup instance opens only after autoremove is queued

Jeff Barnes <jeffbarnes@linux.microsoft.com>
    tracing/user_events: Fail fork when event state duplication fails

Vincent Donnefort <vdonnefort@google.com>
    tracing/remotes: Align field offset in remote_event_format_show()

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing/filters: Use atomic bitops and READ_ONCE() for trace_event_file::flags

Steven Rostedt <rostedt@goodmis.org>
    tracing/probes: Zero out faulted dereferenced fields

Yvan Janssens <yvanj@cyber.gent>
    KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format

Yifan Feng <evanfengff@gmail.com>
    mm/damon/core: fix damos_walk() hang with zero watermarks interval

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

Ivy Lopez <skunkolee@gmail.com>
    net: starfire: fix ioaddr sign-extension causing ioremap() failure

Pin-yen Lin <treapking@google.com>
    gve: Fix link flap after ethtool ops

Douglas Anderson <dianders@chromium.org>
    kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)

Yue Yang <xkeyc@qq.com>
    ntfs: don't let a fatal signal interrupt metadata reads

Xuewen Wang <wangxuewen@kylinos.cn>
    ntfs: fix rollback after MFT bitmap run coalescing

Xuewen Wang <wangxuewen@kylinos.cn>
    ntfs: bound the adjacent cluster in MFT bitmap extension

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    serial: 8250: Make uart_match_port() a 8250 specific function

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    serial: txx9: Drop usage of uart_match_port()

Pengpeng Hou <hppiscas@163.com>
    hwmon: (pmbus/ltc4286) support building the sensor as a module

Takashi Sakamoto <o-takashi@sakamocchi.jp>
    firewire: core: fix use-after-free in build_tree() error path

Chris Mason <mason@kernel.org>
    bpf: Destroy inode storage after an RCU grace period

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

Changwoo Min <changwoo@igalia.com>
    sched_ext: Reset task fields after ops.exit_task()

Chris Mason <mason@kernel.org>
    bpf: Read the pid ns once in bpf_task_from_vpid()

Chris Mason <mason@kernel.org>
    bpf: Reject kprobe_multi links on coming modules

Chris Mason <mason@kernel.org>
    bpf: Reject raw tracepoint links on coming modules

Lee Jones <lee@kernel.org>
    watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms calculation

Andrew Stellman <astellman@stellman-greene.com>
    nvme-hwmon: clamp threshold input before Kelvin conversion

Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
    net: stmmac: Advertise TX checksum offload only when supported

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: refuse the atomic attributes for lines that can sleep

Alexander Sverdlin <alex@sverdlin.org>
    gpio: ep93xx: skip IRQ state update before resource request

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    gpio: avoid undersized array bitmap in get fastpath

Boris Brezillon <boris.brezillon@collabora.com>
    drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs

Boris Brezillon <boris.brezillon@collabora.com>
    drm/panthor: Avoid false positives in iova_mapped_as_huge_page()

Junyoung Jang <graypanda.inzag@gmail.com>
    tcp: do not BUG on an unreadable urgent byte

Björn Töpel <bjorn@kernel.org>
    bpf: Use the checked TCP header length in the syncookie helpers

Ralf Lici <ralf@mandelbit.com>
    ipv6: advance the serial after rebalancing in fib6_ifup and fib6_ifdown

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix spurious RST when SYN_RECV race is lost

Ilia Snezhkov <iasnezhkov@gmail.com>
    drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Ian Rogers <irogers@google.com>
    drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: dp: Unregister child devices on probe failure

Zi-Hao Huang <zi-hao.huang@mediatek.com>
    drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Brad Fitzpatrick <bradfitz@tailscale.com>
    um: time-travel: don't use uninitialized fds from START ACK

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/guc: Sanity check GuC-reported hwconfig table size

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/guc: Reject a duplicate deregister-done G2H

Stuart Summers <stuart.summers@intel.com>
    drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Matthew Brost <matthew.brost@intel.com>
    drm/xe: Bump the LRU on a successful page fault

Matthew Brost <matthew.brost@intel.com>
    drm/xe: Fine grained page fault locking

Raag Jadav <raag.jadav@intel.com>
    drm/xe: Unplug the drm device on probe failure

Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
    drm/xe/guc: Scale suspend wait timeout with preempt timeout

Karthik Poosa <karthik.poosa@intel.com>
    drm/xe/hwmon: Improve mailbox power limit init and visibility

Sk Anirban <sk.anirban@intel.com>
    drm/xe/survivability: Fix infinite loop in aux info traversal

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
    drm/xe/pf: Restore default PF scheduling on failed VF enable

Michael J. Ruhl <michael.j.ruhl@intel.com>
    drm/xe/vsec: VSEC requires soc-remapper

Michal Wajdeczko <michal.wajdeczko@intel.com>
    drm/xe/survivability: Report sysfs failure in one place

Bommu Krishnaiah <krishnaiah.bommu@intel.com>
    drm/xe: Hold a fence reference while waiting for migration

Mani Tofigh <mt4022@columbia.edu>
    net: don't leave napi->timer queued when deleting a napi

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: use scnprintf() in the passthru device_path show

Nilay Shroff <nilay@linux.ibm.com>
    nvmet: introduce struct nvmet_passthru

Andreas Kemnade <andreas@kemnade.info>
    gpio: tc358762: fix reset gpio handling

Andrey Misiurov <amisiurov@cloudlinux.com>
    pfcp: drop packets until the device is initialised

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: report a failed firmware update as a failure

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
    drm/bridge: lt9611uxc: read the flash back in read mode

Liu Ying <victor.liu@nxp.com>
    drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

Usama Arif <usama.arif@linux.dev>
    eth: bnxt: fix the agg page pool recycle ring size

David Hildenbrand (Arm) <david@kernel.org>
    mm/hugetlb: charge the copy made at fork to the parent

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
    dpll: zl3073x: do not block DPLL callbacks while PTP ops wait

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

Tianyi Gao <tianyi@cloudflare.com>
    ice: do not report CHECKSUM_COMPLETE when an XDP program is attached

Jonas Karlman <jonas@kwiboo.se>
    pinctrl: rockchip: Fix pull configuration readback on RK3506

Jonas Karlman <jonas@kwiboo.se>
    pinctrl: rockchip: Fix RK3506 pinctrl support

Herbert Xu <herbert@gondor.apana.org.au>
    mm: kvmalloc: Bail if called with soft or hard IRQs disabled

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

Ding Feng <dingf3ng@gmail.com>
    statmount: retry an overflowed seq buffer before any other check

koraynilay <koray.fra@gmail.com>
    vfs: fix file_getattr hint to request xflags

Breno Leitao <leitao@debian.org>
    iomap: don't update i_size of block devices on buffered write

Uma Shankar <uma.shankar@intel.com>
    drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Alexandre Cassen <acassen@corp.free.fr>
    net/mlx5: HWS, fix action STE double free on rule update

Hui Peng <benquike@gmail.com>
    can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
    ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

SungHwan Jung <onenowy@gmail.com>
    ALSA: hda/realtek: Fix mic mute LED on Acer Predator PHN16-71

Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
    ALSA: hda/realtek: Add quirk for Acer Predator PHN16-71

Ziheng Wei <zihengw03@163.com>
    ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()

Avi Weiss <thnkslprpt@gmail.com>
    bpf: Clear invalid tail bits when populating a cpumask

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

Florian Westphal <fw@strlen.de>
    netfilter: conntrack: limit master chain depth

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    netfilter: nft_synproxy: only handle pure SYN and ACK packets

Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
    ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible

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

Pengpeng Hou <hppiscas@163.com>
    watchdog: atcwdt200: select REGMAP_MMIO

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: xlp: Unregister the GPIO chip on unbind

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: sifive: Unregister the GPIO chip on unbind

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: loongson: Fix potential use-after-free on unbind

Eric Dumazet <edumazet@kernel.org>
    net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()

Aibing Chen <chenaibing@cmss.chinamobile.com>
    net/mlx5: fix a stack over-read in the QP debugfs

Qiliang Yuan <qiliang.yuan@linux.dev>
    ipv6: reject released nexthop object routes in ip6_dst_check()

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Serialize offload stats updates with x->lock

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Wait for an RCU grace period before freeing device state

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Serialize device state teardown

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Give GC list nodes their own storage

Tian Xuechen <202300460064@mail.sdu.edu.cn>
    gpio: mxc: Register syscore callbacks after the platform driver

Kyuwon Cho <kyuwoncho18@gmail.com>
    tipc: compute the rekeying delay without wrapping

Ryan Prinz <rc4d5a@protonmail.com>
    ieee802154: 6lowpan: validate fragment offset against datagram size

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: anycast: delete the anycast route under idev->lock

FUJITA Tomonori <fujita.tomonori@gmail.com>
    net: tn40xx: terminate the PHY software node property array

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit

Kyuwon Cho <kyuwoncho18@gmail.com>
    net/sched: sch_cake: use rcu_dereference_bh() in the cake_mq sync loop

Kory Maincent <kory.maincent@bootlin.com>
    net: pse-pd: tps23881: Fix reported power class

Jisheng Zhang <jszhang@kernel.org>
    net: stmmac: fix uninitialized axi_blen array

Jakub Kicinski <kuba@kernel.org>
    iavf: don't unintentionally switch to symmetric RSS hash

Jakub Kicinski <kuba@kernel.org>
    ice: don't unintentionally switch to symmetric RSS hash

Chris Down <chris@chrisdown.name>
    kho: don't fail kho_init() when debugfs is disabled

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()

Kyuwon Cho <kyuwoncho18@gmail.com>
    sctp: pick the AUTH key by the data chunk type that is sent

Ian Rogers <irogers@google.com>
    net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Shashank Mohan Jain <jain.sm@gmail.com>
    ipv6: fix ioam6_id_wide sysctl on 32-bit architectures

Fernando Fernandez Mancera <fmancera@suse.de>
    netfilter: synproxy: prevent unbounded recursion in transmit path

Daniel Machon <daniel.machon@microchip.com>
    net: sparx5/lan969x: only check the DSM calendar on sparx5

Daniel Machon <daniel.machon@microchip.com>
    net: lan966x: return an error for XDP frames that are not queued

Daniel Machon <daniel.machon@microchip.com>
    net: lan966x: use a dedicated device for DMA operations

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: maili: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: hawi: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: eliza: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: milos: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: sm6115: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: sm8250: mark egpio as a GPIO pin function

Christian Brauner <brauner@kernel.org>
    ext4: don't use the kiocb after a direct read was queued

Hengyu Liang <hengyul@cs.unc.edu>
    bdev: do not report a statx block size below the block size

Avi Weiss <thnkslprpt@gmail.com>
    fs/stat: reject invalid flags for empty paths

Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
    fork: Don't let copy_exec_state() fail before rt_mutex_init_task()

Oleg Nesterov <oleg@redhat.com>
    signal: fix lockup in complete_signal() racing with mt exec

Filipe Manana <fdmanana@suse.com>
    btrfs: fix missing device freeze allow on btrfs_rm_device() failure

Filipe Manana <fdmanana@suse.com>
    btrfs: fix return value to report partial success for direct IO writes

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: don't fail start_transaction() after a forced commit

Johannes Thumshirn <johannes.thumshirn@wdc.com>
    btrfs: zoned: don't release active zone reservations for conventional zones

Yifan Feng <evanfengff@gmail.com>
    btrfs: tests: zoned: fix NULL check of the active bitmap

Filipe Manana <fdmanana@suse.com>
    btrfs: tracepoints: fix wrong order when printing extent map type

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: don't treat a negative zone reservation as free zones

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: finish the zones of a relocated block group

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

Andrey Misiurov <amisiurov@cloudlinux.com>
    ieee802154: keep the original error after a netns rollback

Aryan Arora <aryanarora.w1@gmail.com>
    mac802154: Cancel scan work synchronously during hardware teardown

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: refuse an inexact drive strength in milliamperes

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: send the settings without argument as enabled

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: report an off setting as not set

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: send the drive strength in microamperes

Chris Mason <mason@kernel.org>
    fs: validate atomic writes after O_APPEND and limits

Eric Sandeen <sandeen@redhat.com>
    xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()

Michal Dzik <michal.dzik@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate a PA sync nobody accepts

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Don't keep the handle of a failed PA sync

Ian Rogers <irogers@google.com>
    xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()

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
    Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate PA sync transferred while not pending

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Don't report a cancelled PA sync as failed

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open

Qiliang Yuan <qiliang.yuan@linux.dev>
    nvme-multipath: apply delayed_removal_secs changes to a pending removal

Peng Fan <peng.fan@nxp.com>
    nvme: use assign_bit() where applicable

Qiliang Yuan <qiliang.yuan@linux.dev>
    nvme-multipath: keep a large delayed_removal_secs from wrapping around

Fei Shao <fshao@chromium.org>
    drm/mediatek: Validate gamma_lut size

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy

zoan37 <agentzoan@gmail.com>
    drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167

Hou Tao <houtao1@huawei.com>
    nvme-pci: handle the missed doorbell write due to passthrough req

Shuai Liu <847807867@qq.com>
    mtd: rawnand: samsung: fix pages_per_eraseblock calculation

Frieder Schrempf <frieder.schrempf@kontron.de>
    mtd: spinand: Do not re-enable continuous reads vetoed during variant selection

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    xfrm: iptfs: force a dst reference before queueing an skb

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE

Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
    virtio_balloon: drain update works on probe error paths

Yaohan Li <shunsheng1218@gmail.com>
    virtio_console: defer HVC polling out of the virtqueue callback

Gu Bin <gubin@cmss.chinamobile.com>
    tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Gu Bin <gubin@cmss.chinamobile.com>
    tools/virtio/virtio-trace: fix swapped read/write label in path error

Yuho Choi <oss.patchbox@gmail.com>
    virtio-mem: only mark the device ready in kdump mode with vmcore support

Cosmin Ratiu <cratiu@nvidia.com>
    xfrm: replay: Fix late packet handling with ESN crypto offload

Yasuaki Torimaru <yasuakitorimaru@gmail.com>
    xfrm: account XFRMA_MARK in xfrm_sa_len()

Hans de Goede <johannes.goede@oss.qualcomm.com>
    platform/wmi: Allow wmi module to load when acpi_disabled is set

Karl Mehltretter <kmehltretter@gmail.com>
    media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Cen Zhang <zzzccc427@gmail.com>
    xfrm: hold migrated states through rollback

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep old state references until migration deletion completes

Taniya Das <taniya.das@oss.qualcomm.com>
    clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

Kyle Zeng <kylebot@openai.com>
    xfrm: serialize SA activation with state deletion

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep the mode module pinned until destroy_state returns

Namjae Jeon <linkinjeon@kernel.org>
    ntfs: validate and reserve bad clusters at mount

Baolin Liu <liubaolin@kylinos.cn>
    ntfs: limit MFT mirror comparisons to system records

Wahid Khan <wahidzk0091@gmail.com>
    ntfs: convert a named $DATA stream safely when making room in a record

Chris Mason <mason@kernel.org>
    lsm: put the copy up creds when an LSM hook fails

Hungyu Lin <dennylin0707@gmail.com>
    filemap: prefault writes starting beyond EOF

Jiwoo Kim <arpe1618@gmail.com>
    futex: Don't check lock_ptr of an unqueued requeue-PI waiter

Matheus Barbosa <matheus.barbosa@toradex.com>
    ASoC: nau8822: reprogram PLL after it has been disabled

Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
    ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Zakaria Belkadi <zakaria.belkadi@inria.fr>
    block: bounce user PI when writes may remap reference tags

Hungyu Lin <dennylin0707@gmail.com>
    block: fix discard alignment for non-power-of-two granularities

Niklas Cassel <cassel@kernel.org>
    ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

Qican Ma <goonsomeway@gmail.com>
    Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Sergio Lopez <slp@redhat.com>
    vsock/vmci: reject datagram binds in local network namespaces

Eduard Orehov <e.orehov@ideco.ru>
    selinux: initialize sport/dport in __ad_net_init()

Josef Bacik <josef@toxicpanda.com>
    mptcp: pm: don't let listeners pin their netns

Hyunwoo Kim <imv4bel@gmail.com>
    mptcp: fix use-after-free of the subflow context on the delegated list

Hyunjung Ko <hj351016@gmail.com>
    l2tp: reject short IPv6 address attributes

Rishikesh Jethwani <rjethwani@purestorage.com>
    kcm: reject TLS on attached TCP sockets

Dominik Maier <dmnk@google.com>
    inet: release newly acquired port on inet_csk_listen_start() hash error

Wentao Guan <guanwentao@uniontech.com>
    inet: reject unhashed sockets during timewait purge

Christian Brauner <brauner@kernel.org>
    fs: don't reset userspace_init_fs when PID 1 stops sharing it

Christian Brauner <brauner@kernel.org>
    fs: let pivot_root() move userspace_init_fs when nobody shares it

Christian Brauner <brauner@kernel.org>
    fs: reintroduce SB_I_MULTIROOT

Dominik Maier <dmnk@google.com>
    xattr: require inode owner or CAP_FOWNER to write user.* xattrs on sockets

Christian Brauner <brauner@kernel.org>
    user: don't let a chrooted task join a user namespace

Christian Brauner <brauner@kernel.org>
    mount: don't let an empty mount namespace undo a chroot

Fan Wu <fanwu01@zju.edu.cn>
    kernfs: recheck of->released after acquiring the active reference

Shashank Mohan Jain <jain.sm@gmail.com>
    iomap: fix offset truncation in iomap_fill_dirty_folios() on 32-bit

Christian Brauner <brauner@kernel.org>
    fhandle: only warn about disconnected directories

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
    net: skbuff: limit folio refcount when splicing from sockets

Josef Bacik <josef@toxicpanda.com>
    mm/migrate_device: look up fault folio after a split

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/migrate_device: fix use-after-free of the anon rmap

Chris Mason <mason@kernel.org>
    mm/migrate_device: fix ksmd oops on a migrated KSM page

Josef Bacik <josef@toxicpanda.com>
    mm/migrate_device: don't let go of the fault page

Josef Bacik <josef@toxicpanda.com>
    mm/migrate_device: don't collect a range twice

Josef Bacik <josef@toxicpanda.com>
    mm/migrate_device: allocate THP deferred split heads

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: flush dirty file PMDs before removing rmap

Nhat Pham <nphamcs@gmail.com>
    mm: vmscan: allow writeout of swapcache folios without anon mappings

Shakeel Butt <shakeel.butt@linux.dev>
    mm: mglru: splice all generations when reparenting a memcg

Shakeel Butt <shakeel.butt@linux.dev>
    mm: list_lru: fix NULL deref when a folio moves to the root memcg

David Hildenbrand (Arm) <david@kernel.org>
    mm: flush stale TLB entries before installing a CoW'ed folio

David Hildenbrand (Arm) <david@kernel.org>
    mm/vmscan: flush deferred writable TLB entries before unlocking the folio

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/vma: drop mm asynchronously in vma_start_read()

Nhat Pham <nphamcs@gmail.com>
    mm/swap: skip relocation of tableless clusters

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: delay rmap removal on UP as well

David Hildenbrand (Arm) <david@kernel.org>
    mm/migrate: allocate destination folios before locking a batch

Hui Zhu <zhuhui@kylinos.cn>
    mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()

Daniel Wade <danjwade95@gmail.com>
    mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

David Hildenbrand (Arm) <david@kernel.org>
    mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: mark ptes dirty and soft-dirty on mTHP collapse

David Hildenbrand (Arm) <david@kernel.org>
    mm/hugetlb: fix mremap() racing with page migration

Shakeel Butt <shakeel.butt@linux.dev>
    memcg: flush nr_charged_bytes when the obj stock trylock fails

Josef Bacik <josef@toxicpanda.com>
    hugetlbfs: fix unmapping folios from private VMAs

David Hildenbrand (Arm) <david@kernel.org>
    hugetlbfs: fix integer overflow in fallocate()

Chris Mason <mason@kernel.org>
    fork: clear p->mm when copy_process() fails

Christian Brauner <brauner@kernel.org>
    namespace: allow bind mounts of ephemeral procfs files again

Jun Yang <junvyyang@tencent.com>
    net/sched: act_csum: reject over-long packets before adding the offset

Zhiqi Zhang <zhiqizhangg@gmail.com>
    net/sched: dualpi2: refresh head timestamps after trimming

Jamal Hadi Salim <jhs@mojatatu.com>
    net/sched: sch_teql: unshare the header before writing and fix retry strip

Henry Martin <bsdhenrymartin@gmail.com>
    net: zero the tail of ha->addr when allocating address list entries

Jamal Hadi Salim <jhs@mojatatu.com>
    net: xfrm: interface: restore dst_orig on every xfrm interface

James Clark <jjc@jclark.com>
    net: stmmac: dwmac-socfpga: disable split header on Agilex 5

Suyuan Wang <stevewong@hust.edu.cn>
    net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF

SeungJong Ha <engineer.jjhama@gmail.com>
    net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Kyle Zeng <kylebot@openai.com>
    net: openvswitch: make transport checksums writable

Haiyang Zhang <haiyangz@microsoft.com>
    net: mana: Set 1 usec / 1 comp as default and minimum interrupt moderation

Henry Martin <bsdhenrymartin@gmail.com>
    net: initialize sk_peer_lock in cloned sockets

Jinjie Ruan <ruanjinjie@huawei.com>
    net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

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

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: zero the reservation report tail beyond NUMD

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: validate the LBA format count of a passthrough namespace

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: read CRTO from the capability register

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet: fix the CSTS state iteration in debugfs

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: bound zone append to BIO_MAX_VECS segments

Weiming Shi <bestswngs@gmail.com>
    nvmet-tcp: reserve connect header digest and align PDUs

Guixin Liu <kanie@linux.alibaba.com>
    nvmet-fc: skip hostport handling when the LLDD provides no hosthandle

Guixin Liu <kanie@linux.alibaba.com>
    nvmet-fc: clear the DMA address of the fod that failed mapping

Andrew Morton <akpm@linux-foundation.org>
    ocfs2: unregister the JBD2 shrinker before journal shutdown

Zijie Zhao <zzjas98@gmail.com>
    ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

Mario Limonciello <mario.limonciello@amd.com>
    PCI: Cache bridge firmware secondary bus number

Elkin Cruz <elkin@google.com>
    phonet: fix use-after-free in can_respond()

Jun Yang <junvyyang@tencent.com>
    rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

Jure Rebernik <jure.rebernik@luxonis.com>
    r8169: clear RxOverflow before unmasking interrupts

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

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

Filipe Manana <fdmanana@suse.com>
    btrfs: fix barrier usage in btrfs_record_root_in_trans()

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

Shawn Shao <shawnq1@163.com>
    io_uring: enforce task restrictions on blind MSG_RING

Pavel Begunkov <asml.silence@gmail.com>
    io_uring/zcrx: don't sync dma-bufs

Andrea Parri <parri.andrea@gmail.com>
    io_uring/cancel: arm local work wakeups only for submitter

Andrea Parri <parri.andrea@gmail.com>
    io_uring: close poll activation race when enabling rings

Sechang Lim <rhkrqnwk98@gmail.com>
    io_uring/bpf-ops: validate loop_step before registration

Hengyu Liang <hengyul@cs.unc.edu>
    io_uring/openclose: allow an empty path with O_EMPTYPATH

Chris Mason <mason@kernel.org>
    io_uring/net: restore the cmsg buffer on recvmsg retry

Chris Mason <mason@kernel.org>
    io_uring/net: don't count the buffers of a send bundle

Chris Mason <mason@kernel.org>
    io_uring/cancel: always walk links under timeout_lock

Chris Mason <mason@kernel.org>
    io_uring/timeout: hold timeout_lock for the link splice

Chris Mason <mason@kernel.org>
    io_uring/filetable: don't install O_PATH files

Chris Mason <mason@kernel.org>
    io_uring: free the ring after a grace period

Chris Mason <mason@kernel.org>
    io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put

Chris Mason <mason@kernel.org>
    io_uring/net: don't copy msg_name on a recvmsg retry

Louis Thiery <thiery.louis@gmail.com>
    io_uring/net: don't charge the folio offset to truesize for managed frags

Ihor Solodrai <ihor.solodrai@linux.dev>
    selftests/bpf: Add compare_text_to_expected() helper

Nick Spooner <nicholas.spooner@seagate.com>
    ata: libata-scsi: fix REQUESTED MAX LBA field for REMOVE ELEMENT AND TRUNCATE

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

Kyle Zeng <kylebot@openai.com>
    RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding

Sean Christopherson <seanjc@google.com>
    KVM: x86: Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC

Sean Christopherson <seanjc@google.com>
    KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline wraps

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()

Sean Christopherson <seanjc@google.com>
    KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge SPTE

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: synchronize DH-CHAP secret removal

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-auth: store the DH-CHAP key offset instead of hardcoding it

Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
    drm/amdgpu: clear the entire mapping when partially unmapping


-------------

Diffstat:

 Documentation/admin-guide/mm/kho.rst               |   2 +-
 .../devicetree/bindings/sound/qcom,sm8250.yaml     |   3 +
 .../devicetree/bindings/watchdog/arm,sp805.yaml    |   1 +
 Documentation/driver-api/serial/driver.rst         |   2 +-
 Documentation/networking/ip-sysctl.rst             |   2 +-
 Documentation/networking/kcm.rst                   |   3 +
 Makefile                                           |   4 +-
 arch/arm64/kvm/vgic/vgic-its.c                     |  17 +-
 arch/arm64/kvm/vgic/vgic.c                         | 175 +++++++-------
 arch/loongarch/kvm/mmu.c                           |  12 +-
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/riscv/kvm/gstage.c                            |   9 +-
 arch/riscv/kvm/mmu.c                               |   2 +-
 arch/s390/kvm/s390/vsie.c                          |  18 +-
 arch/um/kernel/time.c                              |  16 +-
 arch/x86/coco/sev/vc-handle.c                      |  35 +++
 arch/x86/entry/entry_64.S                          |   7 +-
 arch/x86/include/asm/nospec-branch.h               |  83 ++++---
 arch/x86/include/asm/sev-common.h                  |   1 +
 arch/x86/kernel/cpu/bugs.c                         |  39 ---
 arch/x86/kernel/cpu/hygon.c                        |  32 +++
 arch/x86/kernel/cpu/mce/amd.c                      |   5 +-
 arch/x86/kernel/fpu/core.c                         |  37 ++-
 arch/x86/kvm/lapic.c                               |  67 +++--
 arch/x86/kvm/mmu/mmu.c                             |  49 +++-
 arch/x86/kvm/vmx/common.h                          |   5 +-
 arch/x86/kvm/vmx/tdx.c                             |   4 +-
 arch/x86/kvm/x86.c                                 |   2 +-
 arch/x86/kvm/xen.c                                 |   7 +-
 arch/x86/lib/retpoline.S                           |   6 +-
 block/bdev.c                                       |   6 +-
 block/bio-integrity.c                              |   5 +
 block/blk-lib.c                                    |  28 +--
 drivers/ata/libata-core.c                          |   1 +
 drivers/ata/libata-scsi.c                          |   3 +
 drivers/block/xen-blkback/xenbus.c                 |   9 +
 drivers/char/mem.c                                 |   2 +-
 drivers/char/virtio_console.c                      |   9 +-
 drivers/clk/qcom/gcc-glymur.c                      |  26 ++
 drivers/dpll/dpll_core.c                           |   4 +-
 drivers/dpll/zl3073x/chan.c                        |  60 +++--
 drivers/dpll/zl3073x/chan.h                        |   2 +
 drivers/dpll/zl3073x/dpll.c                        | 165 +++++++++++--
 drivers/dpll/zl3073x/dpll.h                        |   6 +-
 drivers/firewire/core-topology.c                   |   2 +-
 drivers/firmware/efi/libstub/efistub.h             |   8 +-
 drivers/firmware/efi/libstub/x86-stub.c            |   6 +-
 drivers/gpio/gpio-ep93xx.c                         |   3 +-
 drivers/gpio/gpio-loongson.c                       |   2 +-
 drivers/gpio/gpio-mxc.c                            |   9 +-
 drivers/gpio/gpio-pxa.c                            |  25 +-
 drivers/gpio/gpio-sifive.c                         |   2 +-
 drivers/gpio/gpio-virtuser.c                       |  33 +++
 drivers/gpio/gpio-xlp.c                            |   2 +-
 drivers/gpio/gpiolib-of.c                          |   7 +
 drivers/gpio/gpiolib.c                             |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   6 -
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c |  12 +-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/bridge/nwl-dsi.c                   |   6 +-
 drivers/gpu/drm/bridge/tc358762.c                  |   6 +-
 drivers/gpu/drm/i915/display/intel_plane.c         |  42 ++--
 drivers/gpu/drm/mediatek/mtk_crtc.c                |  26 +-
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  20 +-
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   2 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   9 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   3 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c         |   6 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 drivers/gpu/drm/panthor/panthor_drv.c              |   4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c              |  58 ++++-
 drivers/gpu/drm/xe/xe_configfs.c                   |   6 +-
 drivers/gpu/drm/xe/xe_device.c                     |   2 +-
 drivers/gpu/drm/xe/xe_device_types.h               |   2 +
 drivers/gpu/drm/xe/xe_guc_hwconfig.c               |  19 ++
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  34 ++-
 drivers/gpu/drm/xe/xe_hwmon.c                      |  16 +-
 drivers/gpu/drm/xe/xe_migrate.c                    |  12 +-
 drivers/gpu/drm/xe/xe_pagefault.c                  | 112 +++++----
 drivers/gpu/drm/xe/xe_pci_sriov.c                  |   1 +
 drivers/gpu/drm/xe/xe_survivability_mode.c         |  27 ++-
 drivers/gpu/drm/xe/xe_svm.c                        | 122 +++++++---
 drivers/gpu/drm/xe/xe_svm.h                        |  44 ++++
 drivers/gpu/drm/xe/xe_userptr.c                    |  19 +-
 drivers/gpu/drm/xe/xe_vm.c                         | 113 +++++----
 drivers/gpu/drm/xe/xe_vm_types.h                   |  29 ++-
 drivers/hwmon/pmbus/Kconfig                        |   5 +-
 drivers/hwmon/pmbus/ltc4286.c                      |   1 +
 drivers/irqchip/irq-gic-v3-its.c                   |   3 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |  88 +++----
 drivers/media/platform/amd/isp4/isp4_video.c       |   8 +-
 drivers/mtd/nand/raw/nand_samsung.c                |   6 +-
 drivers/mtd/nand/spi/core.c                        |  23 +-
 drivers/net/dsa/mv88e6xxx/chip.c                   |   2 +-
 drivers/net/ethernet/adaptec/starfire.c            |   6 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |   3 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  64 ++---
 drivers/net/ethernet/huawei/hinic/hinic_main.c     |   5 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |  28 ++-
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c     |   3 +-
 drivers/net/ethernet/intel/ice/ice_base.c          |   7 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |   9 +-
 drivers/net/ethernet/intel/ice/ice_lib.c           |   3 -
 drivers/net/ethernet/intel/ice/ice_main.c          |   2 +
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/neigh.c |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   7 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |   7 +-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |   2 +-
 .../mellanox/mlx5/core/steering/hws/rule.c         |   2 +
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |  34 +--
 .../net/ethernet/microchip/lan966x/lan966x_main.c  |  16 ++
 .../net/ethernet/microchip/lan966x/lan966x_main.h  |  10 +
 .../ethernet/microchip/sparx5/sparx5_calendar.c    |  11 +-
 drivers/net/ethernet/microsoft/mana/gdma_main.c    |   5 +
 drivers/net/ethernet/microsoft/mana/mana_en.c      |  76 ++++--
 drivers/net/ethernet/microsoft/mana/mana_ethtool.c |  26 +-
 drivers/net/ethernet/realtek/r8169_main.c          |  13 +-
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |   5 +-
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  |   2 +-
 drivers/net/ethernet/tehuti/tn40.h                 |   1 -
 drivers/net/ethernet/tehuti/tn40_mdio.c            |  14 +-
 drivers/net/ipvlan/ipvlan_main.c                   |  12 +-
 drivers/net/pfcp.c                                 |   2 +-
 drivers/net/pse-pd/tps23881.c                      |  22 +-
 drivers/net/tap.c                                  |   6 +-
 drivers/net/xen-netback/common.h                   |   1 +
 drivers/net/xen-netback/hash.c                     |  10 +
 drivers/net/xen-netback/interface.c                |   3 +-
 drivers/net/xen-netback/netback.c                  |  15 +-
 drivers/net/xen-netfront.c                         |   3 +
 drivers/nvme/host/auth.c                           |  13 +
 drivers/nvme/host/core.c                           |  19 +-
 drivers/nvme/host/fc.c                             |   2 +-
 drivers/nvme/host/hwmon.c                          |   2 +
 drivers/nvme/host/multipath.c                      |  27 ++-
 drivers/nvme/host/pci.c                            |   8 +-
 drivers/nvme/host/tcp.c                            |  22 +-
 drivers/nvme/target/auth.c                         |  16 +-
 drivers/nvme/target/configfs.c                     |  97 ++++++--
 drivers/nvme/target/core.c                         |  12 +-
 drivers/nvme/target/debugfs.c                      |   9 +-
 drivers/nvme/target/fabrics-cmd.c                  |   2 +-
 drivers/nvme/target/fc.c                           |  23 +-
 drivers/nvme/target/nvmet.h                        |  36 ++-
 drivers/nvme/target/passthru.c                     |  57 +++--
 drivers/nvme/target/pr.c                           |   3 +
 drivers/nvme/target/tcp.c                          |  15 +-
 drivers/nvme/target/zns.c                          |  13 +-
 drivers/pci/probe.c                                |   1 +
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/pinctrl/pinctrl-rockchip.c                 |  58 ++---
 drivers/pinctrl/pinctrl-rockchip.h                 |   1 -
 drivers/pinctrl/pinctrl-scmi.c                     |  82 ++++++-
 drivers/pinctrl/qcom/pinctrl-eliza.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-hawi.c                |   2 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c           |   2 +-
 drivers/pinctrl/qcom/pinctrl-maili.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-milos.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-sm6115.c              |   2 +-
 drivers/pinctrl/qcom/pinctrl-sm8250.c              |   2 +-
 drivers/platform/wmi/core.c                        |   9 +-
 drivers/pmdomain/rockchip/pm-domains.c             |   2 +-
 drivers/ptp/ptp_vmclock.c                          |  63 ++++-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c               |  26 +-
 drivers/target/iscsi/iscsi_target.c                |  14 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |  20 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |   1 +
 drivers/target/iscsi/iscsi_target_login.c          |   1 +
 drivers/target/target_core_sbc.c                   |   6 +
 drivers/tty/serial/8250/8250_core.c                |  27 ++-
 drivers/tty/serial/serial_core.c                   |  27 ---
 drivers/tty/serial/serial_txx9.c                   |   7 +-
 drivers/usb/cdns3/cdns3-imx.c                      |   8 +
 drivers/usb/class/cdc-acm.c                        |  12 +
 drivers/usb/dwc2/core.h                            |   1 +
 drivers/usb/dwc2/gadget.c                          |  21 +-
 drivers/usb/dwc2/hcd.c                             |  15 ++
 drivers/usb/dwc3/core.c                            |   1 +
 drivers/usb/dwc3/dwc3-am62.c                       |   4 +-
 drivers/usb/dwc3/gadget.c                          |   2 -
 drivers/usb/dwc3/host.c                            |   6 +-
 drivers/usb/gadget/composite.c                     |   4 +-
 drivers/usb/gadget/function/f_fs.c                 |  10 +-
 drivers/usb/gadget/function/f_tcm.c                |   4 +-
 drivers/usb/gadget/function/u_ether.c              |  84 ++++---
 drivers/usb/gadget/legacy/inode.c                  |   1 +
 drivers/usb/gadget/udc/bdc/bdc_udc.c               |   3 +-
 drivers/usb/gadget/udc/pch_udc.c                   |  26 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   8 +-
 drivers/usb/host/ehci-orion.c                      |   6 +-
 drivers/usb/host/oxu210hp-hcd.c                    |  23 +-
 drivers/usb/isp1760/isp1760-hcd.c                  |  11 +
 drivers/usb/renesas_usbhs/mod_host.c               |   7 +
 drivers/usb/storage/ene_ub6250.c                   | 110 ++++++---
 drivers/usb/storage/onetouch.c                     |   8 +-
 drivers/usb/storage/scsiglue.c                     |   4 +
 drivers/usb/storage/shuttle_usbat.c                |   4 +-
 drivers/usb/storage/transport.c                    |  31 ++-
 drivers/usb/storage/transport.h                    |   5 +
 drivers/usb/storage/unusual_ene_ub6250.h           |   2 +-
 drivers/usb/typec/anx7411.c                        |   2 +-
 drivers/usb/typec/class.c                          |   2 +-
 drivers/usb/typec/mux.c                            |   2 +-
 drivers/usb/typec/mux/tusb1046.c                   |  14 +-
 drivers/usb/typec/tcpm/tcpm.c                      |  14 +-
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  41 ++++
 drivers/usb/usbip/vhci_rx.c                        |   1 +
 drivers/usb/usbip/vudc_tx.c                        |   2 +-
 drivers/virtio/virtio.c                            |   4 +-
 drivers/virtio/virtio_balloon.c                    |  22 +-
 drivers/virtio/virtio_mem.c                        |   2 +-
 drivers/virtio/virtio_ring.c                       |   7 +
 drivers/watchdog/Kconfig                           |   1 +
 drivers/watchdog/arm_smc_wdt.c                     |   2 +
 drivers/watchdog/bd96801_wdt.c                     |   1 +
 drivers/watchdog/ebc-c384_wdt.c                    |   1 +
 drivers/watchdog/max77620_wdt.c                    |   1 +
 drivers/watchdog/meson_gxbb_wdt.c                  |   1 +
 drivers/watchdog/npcm_wdt.c                        |  17 +-
 drivers/watchdog/rzv2h_wdt.c                       |   6 +-
 drivers/watchdog/sbsa_gwdt.c                       |  30 +--
 drivers/watchdog/sp805_wdt.c                       |  17 +-
 drivers/watchdog/watchdog_dev.c                    |   3 +
 drivers/xen/events/events_base.c                   |  11 +-
 drivers/xen/xen-pciback/conf_space.c               |  15 +-
 fs/btrfs/direct-io.c                               |  24 +-
 fs/btrfs/disk-io.c                                 |  13 +
 fs/btrfs/ioctl.c                                   |   8 +-
 fs/btrfs/tests/zoned-tests.c                       |   2 +-
 fs/btrfs/transaction.c                             |  11 +-
 fs/btrfs/volumes.c                                 |   3 +
 fs/btrfs/zoned.c                                   |  65 ++++-
 fs/btrfs/zoned.h                                   |   9 +-
 fs/dcache.c                                        |   5 +-
 fs/ext4/file.c                                     |  10 +-
 fs/fhandle.c                                       |   5 +-
 fs/file_attr.c                                     |   2 +-
 fs/fs_struct.c                                     |  72 +++---
 fs/hugetlbfs/inode.c                               |  18 +-
 fs/iomap/buffered-io.c                             |   9 +-
 fs/iomap/direct-io.c                               |   3 +
 fs/jbd2/journal.c                                  |  17 +-
 fs/kernfs/file.c                                   |  10 +-
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |  42 +++-
 fs/nfs/super.c                                     |   2 +
 fs/ntfs/aops.c                                     |  60 +++++
 fs/ntfs/attrib.c                                   | 111 ++++++++-
 fs/ntfs/bdev-io.c                                  |   2 +-
 fs/ntfs/bitmap.c                                   |  56 ++++-
 fs/ntfs/bitmap.h                                   |   2 +
 fs/ntfs/dir.c                                      |   4 +-
 fs/ntfs/inode.c                                    |  23 +-
 fs/ntfs/inode.h                                    |   2 +
 fs/ntfs/lcnalloc.c                                 |   2 +-
 fs/ntfs/logfile.c                                  |   4 +-
 fs/ntfs/mft.c                                      |  32 ++-
 fs/ntfs/ntfs.h                                     |   4 +
 fs/ntfs/super.c                                    | 186 ++++++++++++--
 fs/ntfs/volume.h                                   |   2 +
 fs/ocfs2/journal.c                                 |   1 +
 fs/ocfs2/quota_local.c                             |  13 +-
 fs/pnode.c                                         |   6 +
 fs/pnode.h                                         |   2 +
 fs/read_write.c                                    |  13 +
 fs/stat.c                                          |  11 +-
 fs/xattr.c                                         |  10 +-
 fs/xfs/libxfs/xfs_rtrefcount_btree.c               |   3 +-
 fs/xfs/xfs_bmap_util.c                             |  60 +++--
 fs/xfs/xfs_file.c                                  |  17 +-
 fs/xfs/xfs_fsmap.c                                 |   2 +-
 include/acpi/acpi_bus.h                            |  14 +-
 include/asm-generic/tlb.h                          |  16 +-
 include/linux/bootconfig.h                         |  24 ++
 include/linux/bpf_lsm.h                            |   4 +-
 include/linux/fs/super_types.h                     |   1 +
 include/linux/if_vlan.h                            |   2 +
 include/linux/initrd.h                             |   2 +
 include/linux/io_uring_types.h                     |   2 +
 include/linux/jbd2.h                               |   1 +
 include/linux/kernfs.h                             |   2 +-
 include/linux/migrate.h                            |   1 +
 include/linux/mm.h                                 |   2 +-
 include/linux/mm_types.h                           |   4 +-
 include/linux/mtd/spinand.h                        |   4 +
 include/linux/netlink.h                            |   3 +
 include/linux/pci.h                                |   2 +
 include/linux/serial_core.h                        |   2 -
 include/linux/skbuff_ref.h                         |  49 ++++
 include/linux/tcp.h                                |   3 +
 include/linux/trace_events.h                       |   2 +-
 include/linux/user_events.h                        |  16 +-
 include/net/bluetooth/hci.h                        |   2 +
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/esp.h                                  |  51 ++++
 include/net/gso.h                                  |  33 +++
 include/net/inet_connection_sock.h                 |   5 +-
 include/net/ip6_fib.h                              |   1 +
 include/net/ipv6.h                                 |   1 +
 include/net/mana/gdma.h                            |   6 +-
 include/net/mana/mana.h                            |   9 +-
 include/net/netfilter/nf_conntrack_helper.h        |  15 ++
 include/net/sock.h                                 |   1 +
 include/net/tcp.h                                  |  31 ++-
 include/net/xfrm.h                                 |  26 +-
 include/target/iscsi/iscsi_target_core.h           |   3 +
 include/trace/events/btrfs.h                       |   2 +-
 include/uapi/linux/net_dropmon.h                   |   2 +
 init/initramfs.c                                   |  10 +
 init/main.c                                        |  37 ++-
 io_uring/bpf-ops.c                                 |   8 +
 io_uring/cancel.c                                  |  21 +-
 io_uring/filetable.c                               |   3 +
 io_uring/io_uring.c                                |  39 +--
 io_uring/io_uring.h                                |  21 ++
 io_uring/kbuf.c                                    |   3 +
 io_uring/net.c                                     |  27 ++-
 io_uring/openclose.c                               |   5 +-
 io_uring/register.c                                |  21 ++
 io_uring/tctx.c                                    |   3 +
 io_uring/timeout.c                                 |   5 +-
 io_uring/zcrx.c                                    |   6 +-
 kernel/bpf/bpf_inode_storage.c                     |  40 +--
 kernel/bpf/cpumask.c                               |   2 +-
 kernel/bpf/helpers.c                               |   7 +-
 kernel/bpf/token.c                                 |   1 -
 kernel/cgroup/cgroup.c                             |  29 ++-
 kernel/fork.c                                      |  49 ++--
 kernel/futex/requeue.c                             |  11 +-
 kernel/liveupdate/kexec_handover.c                 |  19 +-
 kernel/liveupdate/kexec_handover_debugfs.c         |  19 +-
 kernel/liveupdate/kexec_handover_internal.h        |   8 +-
 kernel/sched/ext/ext.c                             |  33 ++-
 kernel/signal.c                                    |   3 +-
 kernel/trace/bpf_trace.c                           |   9 +-
 kernel/trace/trace.c                               | 130 ++++++----
 kernel/trace/trace.h                               |  27 ++-
 kernel/trace/trace_events.c                        |   8 +-
 kernel/trace/trace_events_filter.c                 | 171 +++++--------
 kernel/trace/trace_events_hist.c                   |  11 +-
 kernel/trace/trace_events_trigger.c                |   5 +-
 kernel/trace/trace_events_user.c                   |   8 +-
 kernel/trace/trace_probe_tmpl.h                    | 103 ++++++--
 kernel/trace/trace_recursion_record.c              |   2 +-
 kernel/trace/trace_remote.c                        |   1 +
 kernel/user_namespace.c                            |   9 +
 kernel/workqueue.c                                 |  14 +-
 lib/bootconfig.c                                   |  17 +-
 lib/buildid.c                                      |  37 ++-
 mm/damon/core.c                                    |  10 +-
 mm/filemap.c                                       |  18 +-
 mm/folio.c                                         |   6 +-
 mm/huge_memory.c                                   |  70 ++++--
 mm/hugetlb.c                                       |  51 +++-
 mm/internal.h                                      |   4 +
 mm/kfence/core.c                                   |   2 +-
 mm/list_lru.c                                      |  13 +-
 mm/madvise.c                                       |  67 ++---
 mm/memcontrol.c                                    |   4 +-
 mm/memory-failure.c                                |   2 +-
 mm/memory.c                                        |  29 ++-
 mm/migrate.c                                       | 133 +++++++---
 mm/migrate_device.c                                | 105 +++++---
 mm/mmap_lock.c                                     |  25 +-
 mm/mmu_gather.c                                    |   4 +-
 mm/page_io.c                                       |   2 +-
 mm/slub.c                                          |   8 +
 mm/swap.h                                          |  10 +
 mm/swapfile.c                                      | 150 ++++++++----
 mm/util.c                                          |   2 +-
 mm/vmalloc.c                                       |   2 +-
 mm/vmscan.c                                        |  27 ++-
 net/8021q/vlan_dev.c                               |  10 +
 net/bluetooth/hci_conn.c                           |  38 ++-
 net/bluetooth/hci_event.c                          |  27 ++-
 net/bluetooth/hci_h4.c                             |   5 +
 net/bluetooth/hci_sync.c                           |  59 ++++-
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 ++
 net/bluetooth/rfcomm/sock.c                        |  41 ++--
 net/bluetooth/rfcomm/tty.c                         |  55 +++--
 net/bluetooth/smp.c                                |   2 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |  16 +-
 net/can/j1939/socket.c                             |   2 +-
 net/core/dev.c                                     |  31 ++-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |  37 +--
 net/core/gro_cells.c                               |   3 +-
 net/core/skbuff.c                                  | 269 ++++++++++++++-------
 net/core/sock.c                                    |  16 +-
 net/core/sock_reuseport.c                          |   3 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ieee802154/core.c                              |   2 +
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/inet_connection_sock.c                    |  51 +++-
 net/ipv4/inet_timewait_sock.c                      |   3 +-
 net/ipv4/syncookies.c                              |   3 +-
 net/ipv4/tcp.c                                     |   2 +-
 net/ipv4/tcp_ao.c                                  |  14 +-
 net/ipv4/tcp_cong.c                                |   3 +
 net/ipv4/tcp_input.c                               |  14 +-
 net/ipv4/tcp_ipv4.c                                |   9 +-
 net/ipv4/tcp_metrics.c                             |   8 +-
 net/ipv4/tcp_minisocks.c                           |  14 +-
 net/ipv4/tcp_offload.c                             |  10 +-
 net/ipv4/tcp_timer.c                               |   3 +-
 net/ipv4/udp_offload.c                             |   5 +-
 net/ipv6/anycast.c                                 |   3 +-
 net/ipv6/esp6.c                                    |   9 +
 net/ipv6/exthdrs_core.c                            |  25 +-
 net/ipv6/ip6_fib.c                                 |  47 +++-
 net/ipv6/ip6_output.c                              |   2 -
 net/ipv6/route.c                                   |  13 +-
 net/ipv6/sysctl_net_ipv6.c                         |  49 +++-
 net/ipv6/tcp_ipv6.c                                |   4 +-
 net/ipv6/tcpv6_offload.c                           |  11 +-
 net/kcm/kcmsock.c                                  |  16 +-
 net/key/af_key.c                                   |   9 +-
 net/l2tp/l2tp_netlink.c                            |  10 +-
 net/mac802154/main.c                               |   2 +
 net/mac802154/scan.c                               |   6 +-
 net/mptcp/mptcp_diag.c                             |  28 ++-
 net/mptcp/options.c                                |  23 +-
 net/mptcp/protocol.c                               |  46 +++-
 net/mptcp/protocol.h                               |  24 +-
 net/mptcp/subflow.c                                |  34 ++-
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_expect.c                |  15 +-
 net/netfilter/nf_conntrack_extend.c                |  31 ++-
 net/netfilter/nf_conntrack_netlink.c               |  36 ++-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  39 ++-
 net/netfilter/nf_tables_api.c                      |   2 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/netlink/af_netlink.c                           |   6 +
 net/netlink/genetlink.c                            |   5 +-
 net/openvswitch/actions.c                          |  80 +++---
 net/phonet/af_phonet.c                             |   4 +-
 net/rxrpc/output.c                                 |   4 +
 net/rxrpc/peer_object.c                            |   6 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_cake.c                               |   4 +-
 net/sched/sch_dualpi2.c                            |   2 +
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 ++-
 net/sctp/chunk.c                                   |   3 +-
 net/sctp/socket.c                                  |   5 +-
 net/tipc/crypto.c                                  |   5 +-
 net/tipc/link.c                                    |  13 +-
 net/tipc/netlink.c                                 |   3 +-
 net/tipc/socket.c                                  |  12 +-
 net/tls/tls_main.c                                 |   3 +
 net/tls/tls_sw.c                                   |  11 +
 net/vmw_vsock/vmci_transport.c                     |   6 +
 net/vmw_vsock/vsock_bpf.c                          |  45 ++--
 net/x25/af_x25.c                                   |   1 +
 net/xdp/xdp_umem.c                                 |  22 +-
 net/xdp/xsk.c                                      |  19 +-
 net/xfrm/espintcp.c                                |   5 +-
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_device.c                             |   4 +-
 net/xfrm/xfrm_interface_bpf.c                      |  19 +-
 net/xfrm/xfrm_interface_core.c                     |  22 +-
 net/xfrm/xfrm_ipcomp.c                             |   2 +-
 net/xfrm/xfrm_iptfs.c                              |  17 +-
 net/xfrm/xfrm_output.c                             |   5 +-
 net/xfrm/xfrm_policy.c                             |  61 +++--
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              | 159 +++++++++---
 net/xfrm/xfrm_user.c                               |  50 +++-
 scripts/Makefile.autofdo                           |   3 +
 scripts/Makefile.warn                              |   1 +
 security/bpf/hooks.c                               |   2 +-
 security/security.c                                |  14 +-
 security/selinux/hooks.c                           |   2 +
 security/selinux/xfrm.c                            |   3 +-
 sound/hda/codecs/realtek/alc269.c                  |   6 +
 sound/soc/amd/yc/acp6x-mach.c                      |   7 +
 sound/soc/codecs/nau8822.c                         |   2 +
 sound/usb/fcp.c                                    |   7 +-
 tools/bootconfig/main.c                            | 136 +++++------
 tools/bootconfig/test-bootconfig.sh                |  17 +-
 .../bpf/prog_tests/prog_tests_framework.c          |  27 +++
 tools/testing/selftests/bpf/testing_helpers.c      |  43 ++++
 tools/testing/selftests/bpf/testing_helpers.h      |   3 +
 tools/virtio/virtio-trace/trace-agent.c            |   2 +-
 tools/virtio/virtio_test.c                         |   2 +-
 virt/kvm/kvm_main.c                                |  61 +++--
 virt/kvm/kvm_mm.h                                  |   2 +
 virt/kvm/pfncache.c                                |  12 +
 502 files changed, 6645 insertions(+), 2581 deletions(-)


