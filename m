Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910120;
	b=RdEvL2MbK4XWNxjiCyfjo2mnIc6UgSaoS4wofcQ7Wjqkh2OGALljmhIFtcUXcRS6e9ll
	 i5kE1cFHGn8BzSW+OyOZcfPrffdXQFAoYCDtjfPvsCcxRpUTEyWIYb7JlyHLrbpYDv6hr
	 RtjBBmbQ6vDUv7BFolJw7tN5E3LL6/o3x8ENKjRwlb26F6yljOAtz8X2vSrzCTqNk2bn+
	 KxUgLNYTgqu3MXzWwZWEnw/1Pz0W+WT59nDQzs0eawOwzNjIwTpgLnVzunbYBP47Tg5hS
	 1SY4JsirN/jW3I0wQyNw7hGujb3ZC0bd2iI7f32hYHqoa3yJGBUoOu8mhoXg4gb6LbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=p8w+oCDYBYKPGJ9dnPF20OljLr592a2NarsOY7fvsU4=;
	b=y/W2cZKnU/RJx/RR37AY9zpOneOHUuCv087xiz+LDgmrwafW631SPgaQUGrNh/ubc2+B
	 OCW/2KVQjPH33XRrv6P7tQUbQNPAQ7Lngb80MpiIsy3E0pVCRzKbLCOrMNSEGkQ3njlgV
	 72CzLxLCChnsWxlSRPuCdGoXXjScEGXwTFVDtnNtwlWVuR3sLL2rDF7uB5O5uc9o/7sna
	 gryXFYF8PGZWfAIGbc2qq5viKeNmfanjlJsi9cW4uewbYbLxZfDUs2p7Ty1lmrHUBGiwJ
	 +vRKgBzEMZukYcV2bNvQtgS+jkeVe/kpeJPcxLwNIL/o0Y54fVm5gru+0T1G4dqmq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xv7X46Eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2078B606A331;
	Thu, 10 Dec 2026 13:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xv7X46Eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49BA1F00A1F;
	Thu, 10 Dec 2026 13:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910120;
	bh=p8w+oCDYBYKPGJ9dnPF20OljLr592a2NarsOY7fvsU4=;
	h=From:To:Cc:Subject:Date;
	b=xv7X46Eo7EAJ+xyPb5SBqdx4yOUE5IriHKs31hg6V02Kv5RHXO/+Ub1zr6nVMufi/
	 dT9YU3ipEv6BOO/zuzWOF3HNn8Am5kkcCaNl2wMAKLS88XekgEHM8CC8qORyHxDtTu
	 H7Vc13fsbC7LbDvbQQd3K5w+CWnQe3VzPDwu6vCY=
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
Subject: [PATCH 6.18 000/588] 6.18.68-rc1 review
Date: Thu, 10 Dec 2026 14:31:12 +0100
Message-ID: <20261210134031.977578958@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.18.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.18.68-rc1
X-KernelTest-Deadline: 2026-12-12T13:40+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.18.68 release.
There are 588 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.18.68-rc1

Michael S. Tsirkin <mst@redhat.com>
    Revert "vhost: split out-of-order used ring batches at every wrap"

Maciej Fijalkowski <maciej.fijalkowski@intel.com>
    ipvlan: unregister upper devices outside pnodes_lock

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Revert "USB: cdc-acm: refuse writes after disconnect"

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

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on subflows falling back at the handshake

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

Atish Patra <atishp@meta.com>
    x86/entry: Make SafeRET robust also against NMIs

Shance Luo <luoshance@hygon.cn>
    x86/CPU: Fix FPDSS on Hygon

Nicolas Brainez <nicolas@brainez.net>
    efistub/x86: Fix the size type of the Apple properties protocol

Ashish Kalra <ashish.kalra@amd.com>
    x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    usb: gadget: composite: pass the validated interface index

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    scsi: target: iscsi: Run the Time2Retain handler in process context

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Andrii Tereshchenko <opensource@andrii.net>
    xfrm/compat: pass on the translated length of a socket policy

Sewook Seo <sewookseo@google.com>
    xfrm: check inner family via skb_dst for small_ipv6 DF clearing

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

Chris Down <chris@chrisdown.name>
    kho: don't release incoming bootmem areas when kho_init() fails

Vineet Gupta <vineet.gupta@linux.dev>
    kbuild: move gcc's -Wconstant-logical-operand to W=2

Hungyu Lin <dennylin0707@gmail.com>
    block: fix discard alignment for non-power-of-two granularities

Christoph Hellwig <hch@lst.de>
    block: add a BIO_MAX_SIZE constant and use it

Christian Brauner <brauner@kernel.org>
    net: don't leak pidfds through a short SO_PEERPIDFD optlen

Christian Brauner <brauner@kernel.org>
    fs: reintroduce SB_I_MULTIROOT

Hyunwoo Kim <imv4bel@gmail.com>
    mptcp: fix use-after-free of the subflow context on the delegated list

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when copying skb frag references

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: use NOFS when allocating while splitting folios

Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
    mm: use PFN_PHYS() in phys_mem_access_prot()

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/migrate_device: fix use-after-free of the anon rmap

Chris Mason <mason@kernel.org>
    mm/migrate_device: fix ksmd oops on a migrated KSM page

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: flush dirty file PMDs before removing rmap

Nhat Pham <nphamcs@gmail.com>
    mm: vmscan: allow writeout of swapcache folios without anon mappings

Baolin Wang <baolin.wang@linux.alibaba.com>
    mm: vmscan: simplify the folio refcount check in pageout()

Baolin Wang <baolin.wang@linux.alibaba.com>
    mm: vmscan: remove folio_test_private() check in pageout()

David Hildenbrand (Arm) <david@kernel.org>
    mm/migrate: allocate destination folios before locking a batch

Shivank Garg <shivankg@amd.com>
    mm/migrate: use migrate_info field instead of private

Shivank Garg <shivankg@amd.com>
    mm/migrate: rename PAGE_ migration flags to FOLIO_

David Hildenbrand (Arm) <david@kernel.org>
    mm/vmscan: flush deferred writable TLB entries before unlocking the folio

David Hildenbrand (Arm) <david@kernel.org>
    mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

Daniel Wade <danjwade95@gmail.com>
    mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Shakeel Butt <shakeel.butt@linux.dev>
    memcg: flush nr_charged_bytes when the obj stock trylock fails

Henry Martin <bsdhenrymartin@gmail.com>
    net: initialize sk_peer_lock in cloned sockets

Kuniyuki Iwashima <kuniyu@google.com>
    net: Add sk_clone().

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: fix one-byte overflow in configfs string show callbacks

Chris Mason <mason@kernel.org>
    tcp: drain the queues of a listen() that fails

Eric Dumazet <edumazet@kernel.org>
    tcp: purge Fast Open RST queue when listen() fails

Eric Dumazet <edumazet@google.com>
    inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    bootconfig: Exclude alignment padding from bootconfig max size

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tools/bootconfig: Consolidate xbc_init() to error message wrapper

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Apply max RTO to non-TFO SYN+ACK.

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

Henry Martin <bsdhenrymartin@gmail.com>
    mm: report all-zero cachestat for DAX mappings

Luke Wang <ziniu.wang_1@nxp.com>
    mmc: sdhci-esdhc-imx: wait for data transfer completion before reset

Jakub Kicinski <kuba@kernel.org>
    bonding: fix the program leak when XDP is replaced

Guannan Wang <wgnbuaa@gmail.com>
    bpf: Use array_map_meta_equal for percpu array inner map replacement

David Carlier <devnexen@gmail.com>
    tracing/filters: Fix glob matching on zero size string fields

Lee Jones <lee@kernel.org>
    tracing/histograms: Reject non-string fields for synthetic string fields

Steven Rostedt <rostedt@goodmis.org>
    tracing: Fix crash on lseek of recursed_functions file in WRONLY mode

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    tracing: Hold file reference in splice buffer_ref

Jeff Barnes <jeffbarnes@linux.microsoft.com>
    tracing/user_events: Fail fork when event state duplication fails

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

Ivy Lopez <skunkolee@gmail.com>
    net: starfire: fix ioaddr sign-extension causing ioremap() failure

Pin-yen Lin <treapking@google.com>
    gve: Fix link flap after ethtool ops

Douglas Anderson <dianders@chromium.org>
    kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)

Alice Mikityanska <alice@isovalent.com>
    net/ipv6: Remove HBH helpers

Alice Mikityanska <alice@isovalent.com>
    net: mana: Remove jumbo_remove step from TX path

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

Tejun Heo <tj@kernel.org>
    sched_ext: Fix this_rq() assumptions in dispatch kfuncs

Andrea Righi <arighi@nvidia.com>
    sched_ext: Preserve rq tracking across local DSQ dispatch

Tejun Heo <tj@kernel.org>
    sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    serial: 8250: Make uart_match_port() a 8250 specific function

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    serial: txx9: Drop usage of uart_match_port()

Hui Zhu <zhuhui@kylinos.cn>
    mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: let the application read data that arrived before CLEAR

Bernard Pidoux <bernard.f6bvp@gmail.com>
    netrom: let the application read data that arrived before DISC

Bernard Pidoux <bernard.f6bvp@gmail.com>
    ax25: let the application read data that arrived before DISC

Alexei Starovoitov <ast@kernel.org>
    bpf: Check that a program and a struct_ops map are for the same struct

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: L2CAP: Hold incoming data until encryption key size is known

Zihan Xi <zihanx@nebusec.ai>
    ipvs: avoid stack overflow from recursive connection expiration

Julian Anastasov <ja@ssi.bg>
    ipvs: fix problems during connection deletion

Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
    wifi: ath12k: Fix failure to create ath12k_dp_peer on MLO reconnect

Rongen Wang <security@nitrohex.com>
    ALSA: timer: Protect the slave instance flags with the timer lock

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Don't queue playback URBs after stop

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    ALSA: usb-audio: fix list_add double-add in push_back_to_ready_list

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: don't use read data that failed signature verification

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Tony Luck <tony.luck@intel.com>
    x86/resctrl: Add SNC support for Granite Rapids "D" CPU

Michael S. Tsirkin <mst@redhat.com>
    vhost: split out-of-order used ring batches at every wrap

Darong Lu <zzyy19904204639@163.com>
    ipvs: wait grace period before reusing destinations

Ryan Roberts <ryan.roberts@arm.com>
    arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

David Francis <David.Francis@amd.com>
    drm/amdkfd: Acquire buffers in CRIU queue restore (again)

Benjamin Cheng <benjamin.cheng@amd.com>
    drm/amdgpu: wait for tlb flush before freeing BO

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: unwind module init on failure

Christian König <christian.koenig@amd.com>
    drm/amdgpu: nuke amdgpu_userq_fence_slab v2

Mario Limonciello (AMD) <superm1@kernel.org>
    amdkfd: Only ignore -ENOENT for KFD init failuires

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: release the IMU firmware with the other GFX microcode

Christian König <christian.koenig@amd.com>
    drm/amdgpu: fix TLB invalidation fence handling v4

Fernand Sieber <sieberf@amazon.com>
    sched/core: Rank DL server picks as deadline in the core-wide pick

Sasha Levin <sashal@kernel.org>
    selftests/ublk: use the configured kernel UAPI headers

Alexei Starovoitov <ast@kernel.org>
    bpf: Emit nospec after calls and atomics that write to the stack

Alexei Starovoitov <ast@kernel.org>
    bpf: Undo insn aux changes of a failed speculative path

Felipe Pereira Stival <v0idpwn@gmail.com>
    tls: don't hide a queued KeyUpdate from poll()

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the type of R0 at the exit of a struct_ops program

Eduard Zingerman <eddyz87@gmail.com>
    bpf: Extract program_returns_void() for clarity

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
    bpf: Leave nothing behind in the frame of bpf_throw()

Alexei Starovoitov <ast@kernel.org>
    bpf: Reserve cookie and ip in the trampoline for tail calls

Alexei Starovoitov <ast@kernel.org>
    bpf: Compare what a hook tells next to its prototype at tail calls

Alexei Starovoitov <ast@kernel.org>
    bpf: Take the attach type of the target for tail calls of an extension

Anton Protopopov <a.s.protopopov@gmail.com>
    bpf: make bpf_insn_successors to return a pointer

Anton Protopopov <a.s.protopopov@gmail.com>
    bpf: generalize and export map_get_next_key for arrays

Anton Protopopov <a.s.protopopov@gmail.com>
    bpf: save the start of functions in bpf_prog_aux

Alexei Starovoitov <ast@kernel.org>
    bpf: Check that an extension fits the hook of its target

Waiman Long <longman@redhat.com>
    tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE cpumask consistent

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Andy Shevchenko <andriy.shevchenko@linux.intel.com>
    ASoC: fsl_asrc: Replace dma_request_slave_channel() by dma_request_chan()

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Can Guo <can.guo@oss.qualcomm.com>
    scsi: ufs: core: Introduce a new ufshcd vops negotiate_pwr_mode()

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: wait on the correct queues in fbnic_queue_stop()

Kiran K <kiran.k@intel.com>
    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access()

Alexander Duyck <alexanderduyck@fb.com>
    fbnic: Initialize and reset the HW stats before they can be read

Alexander Duyck <alexanderduyck@fb.com>
    fbnic: Cover all of the HW stats with the stats lock

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Use controller handles for periodic advertising

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Fix remaining advertising instance UAFs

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

Qu Wenruo <wqu@suse.com>
    btrfs: fix the fsverity callback where unexpected range is verified

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't replay handle reopens inside SMB2_open()

Paulo Alcantara <pc@manguebit.org>
    smb: client: let umount -f stop waiting for reconnects on hard mounts

Paulo Alcantara <pc@manguebit.org>
    smb: client: retry writeback after losing the connection, share or handle

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: wake blocking lock waiters when a delegated lock is released

Debarghya Kundu <debarghyak@google.com>
    gve: Fix backward stats when interface goes down or configuration is adjusted

Kang Chen <k.chen@smail.nju.edu.cn>
    sched_ext: make DSQ iterator stay drained after NULL

Qiqi Liu <liuqiqi@kylinos.cn>
    mm/page_alloc: apply per-task GFP context in bulk allocator

Brendan Jackman <jackmanb@google.com>
    mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()

Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
    mei: me: add ice lake point LP iTouch DID

Paulo Alcantara <pc@manguebit.org>
    smb: client: retry writeback on interrupts and allocation failures

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpiolib: synchronize updates of descriptor labels

Tao Cui <cuitao@kylinos.cn>
    LoongArch: KVM: Clear device pointer in irqchip destroy callbacks

Tiezhu Yang <yangtiezhu@loongson.cn>
    LoongArch: BPF: Make use of beqz and bnez for trampoline branches

Beata Michalska <beata.michalska@arm.com>
    arm64: errata: Extend the workaround for broken AMEVCNTR01 counter

Ridong Chen <chenridong@xiaomi.com>
    cpuset: generalize the validate_partition() interface

Chuck Lever <chuck.lever@oracle.com>
    tls: Consume empty data records in tls_sw_splice_read()

Jakub Kicinski <kuba@kernel.org>
    tls: Break the connection after a burst of empty data records

Alexei Lazar <alazar@nvidia.com>
    net/mlx5e: Fix false WARN_ON_ONCE in flow steering cleanup on RX init failure

Tao Cui <cuitao@kylinos.cn>
    sched_ext: Reject DSQ iterator kfuncs in tracing programs

Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    drm/xe/pf: Program LMTT directory pointer from each GT's init path

Daniel Charles <daniel.charles@intel.com>
    drm/xe/pm: Apply tile workarounds after PCODE initialization

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Clear DEFER_CONNECT before tcp_connect() and in tcp_abort().

Zhan Xusheng <zhanxusheng@xiaomi.com>
    erofs: reset buf->off in erofs_init_metabuf()

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Block E-Switch mode changes during IPsec state creation

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Block E-Switch mode changes during IPsec policy creation

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5e: Serialize ipsec encap reservations with eswitch operations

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

Ridong Chen <chenridong@xiaomi.com>
    cgroup/cpuset: Reset partition data when an invalid partition stays invalid

Jagmeet Randhawa <jagmeet.randhawa@intel.com>
    drm/xe/guc: Do not attribute a TDR disable to a pending suspend

Vinay Belgaumkar <vinay.belgaumkar@intel.com>
    drm/xe: Access GT MMIO after pcode init

Raag Jadav <raag.jadav@intel.com>
    drm/xe/gt: Use GT ordered workqueue for wedging

Karthik Poosa <karthik.poosa@intel.com>
    drm/xe/hwmon: Fix pcode power limit handling

Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
    drm/xe/guc: Protect timeout handling from device unplug

Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
    drm/xe/pat: Return error from xe_pat_init_early() on unknown platform

Nickolai Zeldovich <nickolai@csail.mit.edu>
    sched/deadline: Fix this_bw on class change of a dying task

Christian Brauner <brauner@kernel.org>
    libfs: end offset readdir at positions past DIR_OFFSET_EOD

Christian Brauner <brauner@kernel.org>
    libfs: walk offset directories in offset order

Al Viro <viro@zeniv.linux.org.uk>
    introduce a flag for explicitly marking persistently pinned dentries

Shivam Madlani <shivammadlani5@gmail.com>
    ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Flush rt->from in rt6_uncached_list_flush_dev().

Joseph Kain <jkain@nuro.ai>
    net: stop defer_count outliving the deferred-free list

Eric Dumazet <edumazet@google.com>
    net: do not delay zero-copy skbs in skb_attempt_defer_free()

Eric Dumazet <edumazet@kernel.org>
    ipmr, ip6mr: queue netlink route queries out of band

ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
    can: dev: can_tdc_fill_info(): don't read automatic TDCV if interface is down

Yunye Zhao <yunye.zhao@linux.alibaba.com>
    virtio_blk: freeze the virtqueue layout at probe time

sungbyeongchan <tjdqudcks0424@naver.com>
    virtio_ring: use shadow flags when detaching split descriptors

Jason Wang <jasowang@redhat.com>
    virtio_ring: factor out split indirect detaching logic

zhangdongchuan@eswincomputing.com <zhangdongchuan@eswincomputing.com>
    virtio_ring: code cleanup in detach_buf_split

Alexei Starovoitov <ast@kernel.org>
    bpf: Emit timed may_goto for JITed progs only

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect LTK encryption with RCU

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: SMP: Protect link keys during LTK derivation

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: hci_sync: Update the CIS host feature when enabling LE

Shubhang Kaushik (Ampere) <sh@gentwo.org>
    sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't move a MAP_FIXED address in arena_get_unmapped_area()

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    net: phy: don't require RTNL to detach a PHY from an unregistered netdev

Daejun Park <daejun7.park@samsung.com>
    erofs: apply the stacked fs check to extra file-backed devices

James Calligeros <jcalligeros99@gmail.com>
    ASoC: tas2770: Configure transmit clock edge when setting DAI format

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let lwt_in progs call into IPv6 when it is disabled

Alexei Starovoitov <ast@kernel.org>
    bpf: Set a dst for test runs of lwt_in progs

Alexei Starovoitov <ast@kernel.org>
    bpf: Don't let bpf_arena_free_pages() see a half-set user range

Ayushman Rout <ayushmanrout27@gmail.com>
    bpf: Fix bpf_dynptr_copy() for overlapping ranges in one packet

Kang Yang <kang.yang@oss.qualcomm.com>
    wifi: ath12k: set MSDU payload correctly

Filippo Falezza <effeffe99@gmail.com>
    wifi: ath10k: Stop unanswered temperature reads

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

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    gpio: avoid undersized array bitmap in get fastpath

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

AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
    drm/mediatek: mtk_hdmi: Split driver and add common probe function

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: dp: Unregister child devices on probe failure

Zi-Hao Huang <zi-hao.huang@mediatek.com>
    drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Brad Fitzpatrick <bradfitz@tailscale.com>
    um: time-travel: don't use uninitialized fds from START ACK

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/guc: Reject a duplicate deregister-done G2H

Stuart Summers <stuart.summers@intel.com>
    drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Raag Jadav <raag.jadav@intel.com>
    drm/xe: Unplug the drm device on probe failure

Sk Anirban <sk.anirban@intel.com>
    drm/xe/survivability: Fix infinite loop in aux info traversal

Bommu Krishnaiah <krishnaiah.bommu@intel.com>
    drm/xe: Hold a fence reference while waiting for migration

Mani Tofigh <mt4022@columbia.edu>
    net: don't leave napi->timer queued when deleting a napi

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

Tianyi Gao <tianyi@cloudflare.com>
    ice: do not report CHECKSUM_COMPLETE when an XDP program is attached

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

Alexandre Cassen <acassen@corp.free.fr>
    net/mlx5: HWS, fix action STE double free on rule update

Hui Peng <benquike@gmail.com>
    can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()

Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
    ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init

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

Kory Maincent <kory.maincent@bootlin.com>
    net: pse-pd: tps23881: Fix reported power class

Jakub Kicinski <kuba@kernel.org>
    iavf: don't unintentionally switch to symmetric RSS hash

Jakub Kicinski <kuba@kernel.org>
    ice: don't unintentionally switch to symmetric RSS hash

Kyuwon Cho <kyuwoncho18@gmail.com>
    ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()

Kyuwon Cho <kyuwoncho18@gmail.com>
    sctp: pick the AUTH key by the data chunk type that is sent

Ian Rogers <irogers@google.com>
    net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Kuniyuki Iwashima <kuniyu@google.com>
    ipvlan: Protect ipvl_port.ipvlans with mutex.

Kuniyuki Iwashima <kuniyu@google.com>
    ipvlan: Convert ipvl_port.count to refcount_t.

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
    pinctrl: qcom: milos: mark egpio as a GPIO pin function

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: sm8250: mark egpio as a GPIO pin function

Christian Brauner <brauner@kernel.org>
    ext4: don't use the kiocb after a direct read was queued

Hengyu Liang <hengyul@cs.unc.edu>
    bdev: do not report a statx block size below the block size

Avi Weiss <thnkslprpt@gmail.com>
    fs/stat: reject invalid flags for empty paths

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

Dan Carpenter <dan.carpenter@linaro.org>
    pinctrl: scmi: ignore PIN_CONFIG_PERSIST_STATE

Dan Carpenter <dan.carpenter@linaro.org>
    pinctrl: scmi: Add SCMI_PIN_INPUT_VALUE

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

Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
    Bluetooth: Move H:4 reassembly into the Bluetooth core

Aurelien DESBRIERES <aurelien@hackers.camp>
    Bluetooth: hci_uart: Fix NULL deref in recv callbacks when priv is uninitialized

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Terminate PA sync transferred while not pending

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_event: Don't report a cancelled PA sync as failed

Qiliang Yuan <qiliang.yuan@linux.dev>
    nvme-multipath: apply delayed_removal_secs changes to a pending removal

Peng Fan <peng.fan@nxp.com>
    nvme: use assign_bit() where applicable

John Garry <john.g.garry@oracle.com>
    nvme-multipath: put module reference when delayed removal work is canceled

Qiliang Yuan <qiliang.yuan@linux.dev>
    nvme-multipath: keep a large delayed_removal_secs from wrapping around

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

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167

AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
    drm/mediatek: mtk_hdmi: Add HDMI IP version configuration to pdata

AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
    drm/mediatek: mtk_hdmi: Improve mtk_hdmi_get_all_clk() flexibility

Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
    drm/mediatek: mtk_hdmi: Drop redundant clock retrieval in mtk_hdmi_get_cec_dev

Hou Tao <houtao1@huawei.com>
    nvme-pci: handle the missed doorbell write due to passthrough req

Shuai Liu <847807867@qq.com>
    mtd: rawnand: samsung: fix pages_per_eraseblock calculation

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

Karl Mehltretter <kmehltretter@gmail.com>
    media: videobuf2: finish prepared buffers in VIDIOC_REMOVE_BUFS

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep old state references until migration deletion completes

Taniya Das <taniya.das@oss.qualcomm.com>
    clk: qcom: gcc-glymur: use collapse-voting for PCIe GDSCs

Kyle Zeng <kylebot@openai.com>
    xfrm: serialize SA activation with state deletion

Cen Zhang <zzzccc427@gmail.com>
    xfrm: keep the mode module pinned until destroy_state returns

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

Wentao Guan <guanwentao@uniontech.com>
    inet: reject unhashed sockets during timewait purge

Christian Brauner <brauner@kernel.org>
    user: don't let a chrooted task join a user namespace

Fan Wu <fanwu01@zju.edu.cn>
    kernfs: recheck of->released after acquiring the active reference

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

David Hildenbrand (Arm) <david@kernel.org>
    mm: flush stale TLB entries before installing a CoW'ed folio

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/vma: drop mm asynchronously in vma_start_read()

Nhat Pham <nphamcs@gmail.com>
    mm/swap: skip relocation of tableless clusters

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

Elkin Cruz <elkin@google.com>
    phonet: fix use-after-free in can_respond()

Jun Yang <junvyyang@tencent.com>
    rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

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

Günther Noack <gnoack@google.com>
    HID: logitech-hidpp: Check bounds when deleting force-feedback effects

Kyle Zeng <kylebot@openai.com>
    tracing: Validate user addresses in faultable buffer copies

Donggeun Yoo <donggeunyoo.kernel@gmail.com>
    userfaultfd: clear the inherited uffd bit in move_swap_pte()

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: TEE: Synchronize session lifetime

Hengyu Liang <hengyul@cs.unc.edu>
    ALSA: pcm: oss: Refine slave hw_params after setting format

Bitterblue Smith <rtl8821cerfe2@gmail.com>
    wifi: rtw88: Add more validation for the RX descriptor

Bitterblue Smith <rtl8821cerfe2@gmail.com>
    wifi: rtw88: coex: Ignore BT info byte 5 from RTL8821A

Ping-Ke Shih <pkshih@realtek.com>
    wifi: rtw88: validate RX rate to prevent out-of-bound

Hiroaki Yamamoto <hrak1529@gmail.com>
    wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID list

Filipe Manana <fdmanana@suse.com>
    btrfs: fix barrier usage in btrfs_record_root_in_trans()

Matthew Brost <matthew.brost@intel.com>
    drm/pagemap: Fix folio allocation fallback and use-after-put

Maoyi Xie <maoyi.xie@ntu.edu.sg>
    ipv6: flowlabel: enforce per-netns limit for unprivileged callers

Maoyi Xie <maoyi.xie@ntu.edu.sg>
    ipv6: flowlabel: take ip6_fl_lock across mem_check and fl_intern

0xkato <0xkkato@gmail.com>
    ntfs3: fix OOB write in attr_wof_frame_info()

Pavel Begunkov <asml.silence@gmail.com>
    io_uring/zcrx: don't sync dma-bufs

Pavel Begunkov <asml.silence@gmail.com>
    io_uring/zcrx: cache fallback availability in zcrx ctx

Andrea Parri <parri.andrea@gmail.com>
    io_uring/cancel: arm local work wakeups only for submitter

Andrea Parri <parri.andrea@gmail.com>
    io_uring: close poll activation race when enabling rings

Chris Mason <mason@kernel.org>
    io_uring/net: restore the cmsg buffer on recvmsg retry

Chris Mason <mason@kernel.org>
    io_uring/net: don't count the buffers of a send bundle

Chris Mason <mason@kernel.org>
    io_uring/cancel: always walk links under timeout_lock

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

Ruslan Valiyev <linuxoid@gmail.com>
    serial: core: fix NULL pointer dereference in serial_core_unregister_port()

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

Diego Oliva <diego@bynar.io>
    smb: client: reject short or out-of-range FIND response parameters

Tanuj Sharma <ertanuj96@gmail.com>
    net: rose: fix OOB read in CCITT facility parsing

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: count the length byte when checking the facilities length

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: test the length before the next byte in the facility loops

Ye Liu <ye.liu@linux.dev>
    mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()

Lance Yang <lance.yang@linux.dev>
    mm: fix deferred split queue races during migration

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

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: synchronize DH-CHAP secret removal

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Hold the VRR vblank reference only on active CRTCs

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvmet-auth: store the DH-CHAP key offset instead of hardcoding it

Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
    drm/amdgpu: clear the entire mapping when partially unmapping

Bernard Pidoux <bernard.f6bvp@gmail.com>
    rose: answer a packet on a logical channel we do not know


-------------

Diffstat:

 Documentation/arch/arm64/silicon-errata.rst        |  10 +
 .../devicetree/bindings/watchdog/arm,sp805.yaml    |   1 +
 Documentation/driver-api/serial/driver.rst         |   2 +-
 Documentation/networking/ip-sysctl.rst             |   2 +-
 Documentation/networking/kcm.rst                   |   3 +
 Documentation/networking/tls.rst                   |   7 +-
 Makefile                                           |   4 +-
 arch/arm64/Kconfig                                 |  12 +-
 arch/arm64/kernel/cpu_errata.c                     |   8 +
 arch/arm64/kernel/cpufeature.c                     |   1 -
 arch/arm64/kvm/vgic/vgic-its.c                     |  17 +-
 arch/arm64/kvm/vgic/vgic.c                         | 171 ++++---
 arch/arm64/net/bpf_jit_comp.c                      |   7 +
 arch/loongarch/include/asm/inst.h                  |  21 +
 arch/loongarch/kernel/inst.c                       |  28 ++
 arch/loongarch/kvm/intc/eiointc.c                  |   1 +
 arch/loongarch/kvm/intc/ipi.c                      |   1 +
 arch/loongarch/kvm/intc/pch_pic.c                  |   1 +
 arch/loongarch/kvm/mmu.c                           |  12 +-
 arch/loongarch/net/bpf_jit.c                       |   5 +-
 arch/parisc/kernel/irq.c                           |   4 +-
 arch/s390/kernel/cert_store.c                      |  31 +-
 arch/um/kernel/time.c                              |  16 +-
 arch/x86/coco/sev/vc-handle.c                      |  35 ++
 arch/x86/entry/entry_64.S                          |   7 +-
 arch/x86/include/asm/nospec-branch.h               |  83 +--
 arch/x86/include/asm/sev-common.h                  |   1 +
 arch/x86/kernel/cpu/bugs.c                         |  39 --
 arch/x86/kernel/cpu/hygon.c                        |   3 +
 arch/x86/kernel/cpu/resctrl/monitor.c              |   1 +
 arch/x86/kernel/fpu/core.c                         |  37 +-
 arch/x86/kvm/lapic.c                               |  79 ++-
 arch/x86/kvm/mmu/mmu.c                             |  49 +-
 arch/x86/kvm/vmx/common.h                          |   5 +-
 arch/x86/kvm/vmx/tdx.c                             |   4 +-
 arch/x86/kvm/x86.c                                 |   2 +-
 arch/x86/kvm/xen.c                                 |   7 +-
 arch/x86/lib/retpoline.S                           |   6 +-
 block/bdev.c                                       |   6 +-
 block/bio-integrity.c                              |   5 +
 block/bio.c                                        |  10 +-
 block/blk-lib.c                                    |  35 +-
 block/blk-merge.c                                  |   8 +-
 drivers/ata/libata-core.c                          |   1 +
 drivers/block/virtio_blk.c                         |  31 +-
 drivers/block/xen-blkback/xenbus.c                 |   9 +
 drivers/bluetooth/btintel_pcie.c                   |  24 +-
 drivers/bluetooth/hci_ath.c                        |   3 +
 drivers/bluetooth/hci_bcsp.c                       |   3 +
 drivers/bluetooth/hci_h4.c                         | 126 +----
 drivers/bluetooth/hci_h5.c                         |   3 +
 drivers/bluetooth/hci_uart.h                       |  39 +-
 drivers/char/mem.c                                 |   2 +-
 drivers/char/virtio_console.c                      |   9 +-
 drivers/clk/qcom/gcc-glymur.c                      |  26 +
 drivers/dpll/dpll_core.c                           |   4 +-
 drivers/firewire/core-topology.c                   |   2 +-
 drivers/firmware/efi/libstub/efistub.h             |   8 +-
 drivers/firmware/efi/libstub/x86-stub.c            |   6 +-
 drivers/gpio/gpio-loongson.c                       |   2 +-
 drivers/gpio/gpio-mxc.c                            |   9 +-
 drivers/gpio/gpio-pxa.c                            |  25 +-
 drivers/gpio/gpio-sifive.c                         |   2 +-
 drivers/gpio/gpio-virtuser.c                       |  33 ++
 drivers/gpio/gpio-xlp.c                            |   2 +-
 drivers/gpio/gpiolib.c                             |  12 +-
 drivers/gpio/gpiolib.h                             |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  27 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |  35 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    |  28 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h    |   3 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |  50 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |  22 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   1 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   4 +-
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |   8 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |  13 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  12 +-
 drivers/gpu/drm/bridge/lontium-lt9611uxc.c         |   3 +-
 drivers/gpu/drm/drm_pagemap.c                      |   4 +-
 drivers/gpu/drm/mediatek/Kconfig                   |  11 +-
 drivers/gpu/drm/mediatek/Makefile                  |   1 +
 drivers/gpu/drm/mediatek/mtk_crtc.c                |  29 +-
 drivers/gpu/drm/mediatek/mtk_dp.c                  |  20 +-
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   2 +-
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   9 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                | 557 +--------------------
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c         | 444 ++++++++++++++++
 drivers/gpu/drm/mediatek/mtk_hdmi_common.h         | 188 +++++++
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h           |   1 +
 drivers/gpu/drm/panthor/panthor_drv.c              |   4 +-
 drivers/gpu/drm/xe/regs/xe_gt_regs.h               |   1 +
 drivers/gpu/drm/xe/xe_configfs.c                   |   6 +-
 drivers/gpu/drm/xe/xe_device.c                     |   8 +-
 drivers/gpu/drm/xe/xe_device.h                     |   4 +
 drivers/gpu/drm/xe/xe_gt.c                         |  42 +-
 drivers/gpu/drm/xe/xe_gt_types.h                   |   9 +
 drivers/gpu/drm/xe/xe_guc.c                        |   1 -
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  67 ++-
 drivers/gpu/drm/xe/xe_hwmon.c                      |  78 ++-
 drivers/gpu/drm/xe/xe_lmtt.c                       |  60 ++-
 drivers/gpu/drm/xe/xe_lmtt.h                       |   5 +-
 drivers/gpu/drm/xe/xe_migrate.c                    |  12 +-
 drivers/gpu/drm/xe/xe_pat.c                        |  11 +-
 drivers/gpu/drm/xe/xe_pat.h                        |   4 +-
 drivers/gpu/drm/xe/xe_pm.c                         |  22 +-
 drivers/gpu/drm/xe/xe_survivability_mode.c         |   6 +-
 drivers/hid/hid-logitech-hidpp.c                   |  15 +-
 drivers/irqchip/irq-gic-v3-its.c                   |   3 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |  88 ++--
 drivers/misc/mei/hw-me-regs.h                      |   1 +
 drivers/misc/mei/pci-me.c                          |   1 +
 drivers/mmc/host/sdhci-esdhc-imx.c                 |  18 +
 drivers/mtd/nand/raw/nand_samsung.c                |   6 +-
 drivers/net/bonding/bond_main.c                    |   8 +-
 drivers/net/can/dev/netlink.c                      |  15 +-
 drivers/net/dsa/mv88e6xxx/chip.c                   |   2 +-
 drivers/net/ethernet/adaptec/starfire.c            |   6 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  21 -
 drivers/net/ethernet/google/gve/gve.h              |   7 +
 drivers/net/ethernet/google/gve/gve_main.c         | 193 +++++--
 drivers/net/ethernet/google/gve/gve_tx_dqo.c       |   3 -
 drivers/net/ethernet/huawei/hinic/hinic_main.c     |   5 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |  28 +-
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c     |   3 +-
 drivers/net/ethernet/intel/ice/ice_base.c          |   7 +
 drivers/net/ethernet/intel/ice/ice_ethtool.c       |   9 +-
 drivers/net/ethernet/intel/ice/ice_lib.c           |   3 -
 drivers/net/ethernet/intel/ice/ice_main.c          |   2 +
 drivers/net/ethernet/intel/ice/ice_txrx.c          |   3 -
 .../net/ethernet/marvell/prestera/prestera_rxtx.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c    |  16 +-
 drivers/net/ethernet/mellanox/mlx4/en_tx.c         |  42 +-
 drivers/net/ethernet/mellanox/mlx5/core/debugfs.c  |   7 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/neigh.c |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en/rep/tc.c    |   3 +-
 .../ethernet/mellanox/mlx5/core/en/tc_tun_encap.c  |   7 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   |  61 ++-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.h   |   2 +-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         |  25 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c  |   9 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  16 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   3 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |  75 +--
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.h  |  14 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |  36 +-
 .../net/ethernet/mellanox/mlx5/core/sf/dev/dev.c   |   2 +-
 .../mellanox/mlx5/core/steering/hws/rule.c         |   2 +
 drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c    |   3 -
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c    |   8 +
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c   |  24 +-
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h   |   1 +
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c        |  16 +-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c       |  14 +-
 .../net/ethernet/microchip/lan966x/lan966x_fdma.c  |  34 +-
 .../net/ethernet/microchip/lan966x/lan966x_main.c  |  16 +
 .../net/ethernet/microchip/lan966x/lan966x_main.h  |  10 +
 .../ethernet/microchip/sparx5/sparx5_calendar.c    |  11 +-
 drivers/net/ethernet/microsoft/mana/mana_bpf.c     |   9 +-
 drivers/net/ethernet/microsoft/mana/mana_en.c      |  14 +-
 drivers/net/ethernet/realtek/r8169_main.c          |  13 +-
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |   3 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |   5 +-
 drivers/net/ethernet/tehuti/tn40.h                 |   1 -
 drivers/net/ethernet/tehuti/tn40_mdio.c            |  14 +-
 drivers/net/ipvlan/ipvlan.h                        |  10 +-
 drivers/net/ipvlan/ipvlan_main.c                   | 138 +++--
 drivers/net/ipvlan/ipvtap.c                        |  23 +-
 drivers/net/pfcp.c                                 |   2 +-
 drivers/net/phy/phy_device.c                       |   7 +-
 drivers/net/pse-pd/tps23881.c                      |  22 +-
 drivers/net/tap.c                                  |   6 +-
 drivers/net/wireless/ath/ath10k/core.c             |   1 +
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 +
 drivers/net/wireless/ath/ath12k/dp_mon.c           |   8 +-
 drivers/net/wireless/ath/ath12k/mac.c              |  14 +-
 drivers/net/wireless/realtek/rtw88/coex.c          |   3 +
 drivers/net/wireless/realtek/rtw88/pci.c           |  16 +-
 drivers/net/wireless/realtek/rtw88/rtw8822bu.c     |   2 +
 drivers/net/wireless/realtek/rtw88/rx.c            |  27 +-
 drivers/net/wireless/realtek/rtw88/rx.h            |   6 +-
 drivers/net/wireless/realtek/rtw88/sdio.c          |   8 +-
 drivers/net/wireless/realtek/rtw88/usb.c           |   9 +-
 drivers/net/xen-netback/common.h                   |   1 +
 drivers/net/xen-netback/hash.c                     |  10 +
 drivers/net/xen-netback/interface.c                |   3 +-
 drivers/net/xen-netback/netback.c                  |  15 +-
 drivers/net/xen-netfront.c                         |   3 +
 drivers/nvme/host/auth.c                           |  13 +
 drivers/nvme/host/core.c                           |  22 +-
 drivers/nvme/host/fc.c                             |   2 +-
 drivers/nvme/host/hwmon.c                          |   2 +
 drivers/nvme/host/multipath.c                      |  27 +-
 drivers/nvme/host/pci.c                            |   8 +-
 drivers/nvme/host/tcp.c                            |  22 +-
 drivers/nvme/target/auth.c                         |  16 +-
 drivers/nvme/target/configfs.c                     |  97 +++-
 drivers/nvme/target/core.c                         |  12 +-
 drivers/nvme/target/debugfs.c                      |   9 +-
 drivers/nvme/target/fabrics-cmd.c                  |   2 +-
 drivers/nvme/target/fc.c                           |  23 +-
 drivers/nvme/target/nvmet.h                        |  36 +-
 drivers/nvme/target/passthru.c                     |  57 ++-
 drivers/nvme/target/pr.c                           |   3 +
 drivers/nvme/target/tcp.c                          |  15 +-
 drivers/nvme/target/zns.c                          |  13 +-
 drivers/pinctrl/meson/pinctrl-meson8.c             |   6 +-
 drivers/pinctrl/pinctrl-scmi.c                     | 117 ++++-
 drivers/pinctrl/qcom/pinctrl-milos.c               |   2 +-
 drivers/pinctrl/qcom/pinctrl-sm8250.c              |   2 +-
 drivers/pmdomain/rockchip/pm-domains.c             |   2 +-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c               |  26 +-
 drivers/target/iscsi/iscsi_target.c                |  14 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |  20 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |   1 +
 drivers/target/iscsi/iscsi_target_login.c          |   1 +
 drivers/target/target_core_sbc.c                   |   6 +
 drivers/tty/serial/8250/8250_core.c                |  33 +-
 drivers/tty/serial/serial_core.c                   |  52 +-
 drivers/tty/serial/serial_txx9.c                   |   7 +-
 drivers/ufs/core/ufs-debugfs.c                     |   8 +-
 drivers/ufs/core/ufs-hwmon.c                       |  12 +-
 drivers/ufs/core/ufshcd-priv.h                     |  14 +-
 drivers/ufs/core/ufshcd.c                          |  70 ++-
 drivers/ufs/host/ufs-exynos.c                      |  34 +-
 drivers/ufs/host/ufs-hisi.c                        |  23 +-
 drivers/ufs/host/ufs-mediatek.c                    |  51 +-
 drivers/ufs/host/ufs-qcom.c                        |  24 +-
 drivers/ufs/host/ufs-sprd.c                        |   3 -
 drivers/ufs/host/ufshcd-pci.c                      |   6 +-
 drivers/usb/cdns3/cdns3-imx.c                      |   8 +
 drivers/usb/class/cdc-acm.c                        |  12 +
 drivers/usb/dwc2/core.h                            |   1 +
 drivers/usb/dwc2/gadget.c                          |  21 +-
 drivers/usb/dwc2/hcd.c                             |  15 +
 drivers/usb/dwc3/dwc3-am62.c                       |   4 +-
 drivers/usb/dwc3/host.c                            |   2 +-
 drivers/usb/gadget/composite.c                     |   4 +-
 drivers/usb/gadget/function/f_fs.c                 |  10 +-
 drivers/usb/gadget/function/f_tcm.c                |   4 +-
 drivers/usb/gadget/function/u_ether.c              |  84 ++--
 drivers/usb/gadget/legacy/inode.c                  |   1 +
 drivers/usb/gadget/udc/bdc/bdc_udc.c               |   3 +-
 drivers/usb/gadget/udc/pch_udc.c                   |  26 +-
 drivers/usb/gadget/udc/snps_udc_plat.c             |   8 +-
 drivers/usb/host/ehci-orion.c                      |   6 +-
 drivers/usb/host/oxu210hp-hcd.c                    |  23 +-
 drivers/usb/isp1760/isp1760-hcd.c                  |  11 +
 drivers/usb/renesas_usbhs/mod_host.c               |   7 +
 drivers/usb/storage/ene_ub6250.c                   | 110 ++--
 drivers/usb/storage/onetouch.c                     |   8 +-
 drivers/usb/storage/scsiglue.c                     |   4 +
 drivers/usb/storage/shuttle_usbat.c                |   4 +-
 drivers/usb/storage/transport.c                    |  31 +-
 drivers/usb/storage/transport.h                    |   5 +
 drivers/usb/storage/unusual_ene_ub6250.h           |   2 +-
 drivers/usb/typec/anx7411.c                        |   2 +-
 drivers/usb/typec/class.c                          |   2 +-
 drivers/usb/typec/mux/tusb1046.c                   |  14 +-
 drivers/usb/usbip/vhci_rx.c                        |   1 +
 drivers/usb/usbip/vudc_tx.c                        |   2 +-
 drivers/virtio/virtio.c                            |   4 +-
 drivers/virtio/virtio_balloon.c                    |  22 +-
 drivers/virtio/virtio_mem.c                        |   2 +-
 drivers/virtio/virtio_ring.c                       |  77 +--
 drivers/watchdog/arm_smc_wdt.c                     |   2 +
 drivers/watchdog/bd96801_wdt.c                     |   1 +
 drivers/watchdog/ebc-c384_wdt.c                    |   1 +
 drivers/watchdog/max77620_wdt.c                    |   1 +
 drivers/watchdog/meson_gxbb_wdt.c                  |   1 +
 drivers/watchdog/npcm_wdt.c                        |  17 +-
 drivers/watchdog/rzv2h_wdt.c                       |   6 +-
 drivers/watchdog/sbsa_gwdt.c                       |  30 +-
 drivers/watchdog/sp805_wdt.c                       |  17 +-
 drivers/xen/events/events_base.c                   |  11 +-
 drivers/xen/xen-pciback/conf_space.c               |  15 +-
 fs/btrfs/direct-io.c                               |  24 +-
 fs/btrfs/disk-io.c                                 |  13 +
 fs/btrfs/extent_io.c                               |   2 +-
 fs/btrfs/ioctl.c                                   |   8 +-
 fs/btrfs/transaction.c                             |   9 +-
 fs/btrfs/zoned.c                                   |  28 +-
 fs/btrfs/zoned.h                                   |   6 +-
 fs/dcache.c                                        |  32 +-
 fs/erofs/data.c                                    |   1 +
 fs/erofs/super.c                                   |  18 +-
 fs/ext4/file.c                                     |   6 +-
 fs/fhandle.c                                       |   5 +-
 fs/file_attr.c                                     |   2 +-
 fs/hugetlbfs/inode.c                               |  18 +-
 fs/iomap/direct-io.c                               |   3 +
 fs/jbd2/journal.c                                  |  17 +-
 fs/kernfs/file.c                                   |  10 +-
 fs/libfs.c                                         |  87 +---
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |  33 +-
 fs/nfs/inode.c                                     |  68 ++-
 fs/nfs/nfs4proc.c                                  |  21 +-
 fs/nfs/super.c                                     |   2 +
 fs/ntfs3/attrib.c                                  |   6 +
 fs/ocfs2/journal.c                                 |   1 +
 fs/ocfs2/quota_local.c                             |  13 +-
 fs/pnode.c                                         |   6 +
 fs/pnode.h                                         |   2 +
 fs/smb/client/cifsfs.c                             | 117 +++--
 fs/smb/client/cifsglob.h                           |  17 +
 fs/smb/client/cifsproto.h                          |   4 +-
 fs/smb/client/cifssmb.c                            |  55 +-
 fs/smb/client/connect.c                            |  69 ++-
 fs/smb/client/file.c                               | 277 ++++++++--
 fs/smb/client/misc.c                               |  16 +-
 fs/smb/client/smb2file.c                           |  18 +-
 fs/smb/client/smb2pdu.c                            |  73 ++-
 fs/smb/client/trace.h                              |   2 +
 fs/stat.c                                          |  11 +-
 fs/xfs/libxfs/xfs_rtrefcount_btree.c               |   3 +-
 fs/xfs/xfs_bmap_util.c                             |  60 ++-
 fs/xfs/xfs_fsmap.c                                 |   2 +-
 include/acpi/acpi_bus.h                            |  14 +-
 include/asm-generic/tlb.h                          |  16 +-
 include/linux/blk_types.h                          |   3 +-
 include/linux/bootconfig.h                         |  24 +
 include/linux/bpf.h                                |  10 +
 include/linux/bpf_verifier.h                       |  12 +-
 include/linux/btf.h                                |   1 +
 include/linux/dcache.h                             |   1 +
 include/linux/fs.h                                 |   1 +
 include/linux/if_vlan.h                            |   2 +
 include/linux/initrd.h                             |   2 +
 include/linux/io_uring_types.h                     |  13 +-
 include/linux/ipv6.h                               |   1 -
 include/linux/jbd2.h                               |   1 +
 include/linux/kernfs.h                             |   2 +-
 include/linux/migrate.h                            |   1 +
 include/linux/mm_types.h                           |   3 +
 include/linux/mroute_base.h                        |   2 +
 include/linux/netlink.h                            |   3 +
 include/linux/nfs_fs_sb.h                          |   1 +
 include/linux/sched/isolation.h                    |   2 +
 include/linux/serial_core.h                        |   2 -
 include/linux/skbuff_ref.h                         |  50 ++
 include/linux/tcp.h                                |   3 +
 include/linux/trace_events.h                       |   2 +-
 include/linux/user_events.h                        |  16 +-
 include/net/bluetooth/hci.h                        |   2 +
 include/net/bluetooth/hci_core.h                   |   1 +
 include/net/bluetooth/hci_h4.h                     |  60 +++
 include/net/bluetooth/hci_sync.h                   |   1 +
 include/net/bluetooth/l2cap.h                      |   5 +
 include/net/bluetooth/rfcomm.h                     |   2 +
 include/net/esp.h                                  |  51 ++
 include/net/gso.h                                  |  33 ++
 include/net/inet_common.h                          |   2 +-
 include/net/inet_connection_sock.h                 |   5 +-
 include/net/ip_vs.h                                |   5 +-
 include/net/ipv6.h                                 |  78 +--
 include/net/mana/mana.h                            |   5 +-
 include/net/netns/ipv6.h                           |   1 +
 include/net/request_sock.h                         |   2 -
 include/net/rose.h                                 |   1 +
 include/net/sock.h                                 |   8 +-
 include/net/tcp.h                                  |  30 +-
 include/net/tls.h                                  |   1 +
 include/net/xfrm.h                                 |  17 +-
 include/target/iscsi/iscsi_target_core.h           |   3 +
 include/trace/events/btrfs.h                       |   2 +-
 include/uapi/linux/net_dropmon.h                   |   2 +
 include/ufs/ufshcd.h                               |  17 +-
 init/initramfs.c                                   |  10 +
 init/main.c                                        |  37 +-
 io_uring/cancel.c                                  |  26 +-
 io_uring/filetable.c                               |   3 +
 io_uring/io_uring.c                                |  18 +-
 io_uring/kbuf.c                                    |   3 +
 io_uring/net.c                                     |  27 +-
 io_uring/register.c                                |   2 +
 io_uring/tctx.c                                    |  13 +-
 io_uring/zcrx.c                                    |  18 +-
 io_uring/zcrx.h                                    |   1 +
 kernel/bpf/arena.c                                 |  19 +-
 kernel/bpf/arraymap.c                              |  21 +-
 kernel/bpf/bpf_struct_ops.c                        |   1 +
 kernel/bpf/btf.c                                   |  10 +
 kernel/bpf/core.c                                  |  28 +-
 kernel/bpf/cpumask.c                               |   2 +-
 kernel/bpf/helpers.c                               |  39 +-
 kernel/bpf/liveness.c                              |  36 +-
 kernel/bpf/syscall.c                               |  18 +
 kernel/bpf/token.c                                 |   1 -
 kernel/bpf/verifier.c                              | 189 ++++---
 kernel/cgroup/cgroup.c                             |  29 +-
 kernel/cgroup/cpuset.c                             | 140 +++---
 kernel/fork.c                                      |  39 +-
 kernel/futex/requeue.c                             |  11 +-
 kernel/liveupdate/kexec_handover.c                 |  10 +-
 kernel/sched/core.c                                |  50 +-
 kernel/sched/deadline.c                            |   2 +-
 kernel/sched/ext.c                                 | 138 +++--
 kernel/sched/isolation.c                           |  11 +
 kernel/signal.c                                    |   3 +-
 kernel/time/tick-sched.c                           |   6 +
 kernel/trace/bpf_trace.c                           |   9 +-
 kernel/trace/trace.c                               |  13 +-
 kernel/trace/trace.h                               |  18 +-
 kernel/trace/trace_events.c                        |   2 +-
 kernel/trace/trace_events_filter.c                 |  16 +-
 kernel/trace/trace_events_hist.c                   |  11 +-
 kernel/trace/trace_events_trigger.c                |   5 +-
 kernel/trace/trace_events_user.c                   |   8 +-
 kernel/trace/trace_recursion_record.c              |   2 +-
 kernel/user_namespace.c                            |   9 +
 kernel/workqueue.c                                 |  14 +-
 lib/bootconfig.c                                   |  17 +-
 lib/buildid.c                                      |  37 +-
 mm/filemap.c                                       |  18 +-
 mm/huge_memory.c                                   |  67 ++-
 mm/hugetlb.c                                       |  21 +-
 mm/internal.h                                      |   4 +
 mm/madvise.c                                       |  65 +--
 mm/memcontrol.c                                    |   2 +
 mm/memory.c                                        |  11 +-
 mm/migrate.c                                       | 205 +++++---
 mm/migrate_device.c                                |  42 +-
 mm/mmap_lock.c                                     |  25 +-
 mm/mmu_gather.c                                    |   4 +-
 mm/page_alloc.c                                    |   9 +-
 mm/page_owner.c                                    |  14 +-
 mm/swap.c                                          |   6 +-
 mm/swapfile.c                                      |   7 +
 mm/userfaultfd.c                                   |   1 +
 mm/vmscan.c                                        |  46 +-
 net/8021q/vlan_dev.c                               |  10 +
 net/ax25/af_ax25.c                                 |  38 +-
 net/bluetooth/Makefile                             |   2 +-
 net/bluetooth/hci_conn.c                           |  24 +-
 net/bluetooth/hci_event.c                          |  39 +-
 net/bluetooth/hci_h4.c                             | 165 ++++++
 net/bluetooth/hci_sync.c                           | 381 +++++++++++---
 net/bluetooth/l2cap_core.c                         |  41 +-
 net/bluetooth/mgmt.c                               |  29 +-
 net/bluetooth/mgmt_config.c                        |   8 +
 net/bluetooth/rfcomm/core.c                        |  23 +
 net/bluetooth/rfcomm/sock.c                        |  41 +-
 net/bluetooth/rfcomm/tty.c                         |  55 +-
 net/bluetooth/smp.c                                |  31 +-
 net/bpf/test_run.c                                 |   3 +-
 net/bridge/netfilter/nf_conntrack_bridge.c         |  16 +-
 net/can/j1939/socket.c                             |   2 +-
 net/core/bpf_sk_storage.c                          |   4 +
 net/core/dev.c                                     |  45 +-
 net/core/dev_addr_lists.c                          |   3 +-
 net/core/filter.c                                  |  24 +-
 net/core/gro.c                                     |   2 -
 net/core/gro_cells.c                               |   3 +-
 net/core/request_sock.c                            |  24 -
 net/core/skbuff.c                                  | 106 ++--
 net/core/skmsg.c                                   |  12 +-
 net/core/sock.c                                    |  40 +-
 net/core/sock_map.c                                |   3 +-
 net/core/sock_reuseport.c                          |   3 +
 net/ieee802154/6lowpan/reassembly.c                |   3 +
 net/ieee802154/core.c                              |   2 +
 net/ipv4/af_inet.c                                 |  10 +-
 net/ipv4/esp4.c                                    |   9 +
 net/ipv4/inet_connection_sock.c                    |  60 ++-
 net/ipv4/inet_timewait_sock.c                      |   3 +-
 net/ipv4/ipmr.c                                    | 104 ++--
 net/ipv4/syncookies.c                              |   3 +-
 net/ipv4/tcp.c                                     |  11 +-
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
 net/ipv6/ip6_fib.c                                 |   3 +
 net/ipv6/ip6_flowlabel.c                           |  46 +-
 net/ipv6/ip6_offload.c                             |  33 +-
 net/ipv6/ip6_output.c                              |  22 +-
 net/ipv6/ip6mr.c                                   |  76 +--
 net/ipv6/route.c                                   |  22 +-
 net/ipv6/sysctl_net_ipv6.c                         |  49 +-
 net/ipv6/tcp_ipv6.c                                |   4 +-
 net/ipv6/tcpv6_offload.c                           |  11 +-
 net/kcm/kcmsock.c                                  |  16 +-
 net/key/af_key.c                                   |   9 +-
 net/l2tp/l2tp_netlink.c                            |  10 +-
 net/mac802154/main.c                               |   2 +
 net/mac802154/scan.c                               |   6 +-
 net/mptcp/options.c                                |  23 +-
 net/mptcp/protocol.c                               |  39 +-
 net/mptcp/protocol.h                               |  24 +-
 net/mptcp/subflow.c                                |  34 +-
 net/ncsi/ncsi-manage.c                             |   4 +-
 net/ncsi/ncsi-rsp.c                                |  12 +-
 net/netfilter/ipvs/ip_vs_conn.c                    | 127 +++--
 net/netfilter/ipvs/ip_vs_ctl.c                     | 111 +++-
 net/netfilter/ipvs/ip_vs_sync.c                    |   2 +-
 net/netfilter/nf_conntrack_core.c                  |   1 +
 net/netfilter/nf_conntrack_extend.c                |  31 +-
 net/netfilter/nf_conntrack_standalone.c            |   3 +
 net/netfilter/nf_synproxy_core.c                   |  39 +-
 net/netfilter/nf_tables_api.c                      |   2 +-
 net/netfilter/nft_synproxy.c                       |   8 +-
 net/netfilter/xt_IDLETIMER.c                       |   7 +
 net/netlink/af_netlink.c                           |   6 +
 net/netlink/genetlink.c                            |   5 +-
 net/netrom/af_netrom.c                             |  39 +-
 net/openvswitch/actions.c                          |  80 +--
 net/phonet/af_phonet.c                             |   4 +-
 net/rose/af_rose.c                                 |  42 +-
 net/rose/rose_link.c                               |  32 ++
 net/rose/rose_route.c                              |  62 ++-
 net/rose/rose_subr.c                               |   9 +-
 net/rxrpc/output.c                                 |   4 +
 net/rxrpc/peer_object.c                            |   6 +-
 net/sched/act_csum.c                               |  10 +-
 net/sched/sch_dualpi2.c                            |   2 +
 net/sched/sch_fq_pie.c                             |   2 +
 net/sched/sch_teql.c                               |  30 +-
 net/sctp/chunk.c                                   |   3 +-
 net/sctp/socket.c                                  |   5 +-
 net/tipc/crypto.c                                  |   5 +-
 net/tipc/link.c                                    |  13 +-
 net/tipc/netlink.c                                 |   3 +-
 net/tipc/socket.c                                  |  12 +-
 net/tls/tls_main.c                                 |  10 +-
 net/tls/tls_sw.c                                   |  90 +++-
 net/vmw_vsock/vsock_bpf.c                          |  45 +-
 net/x25/af_x25.c                                   |   1 +
 net/xdp/xdp_umem.c                                 |  22 +-
 net/xdp/xsk.c                                      |  17 -
 net/xfrm/espintcp.c                                |   3 +
 net/xfrm/xfrm_compat.c                             |  18 +-
 net/xfrm/xfrm_device.c                             |   4 +-
 net/xfrm/xfrm_interface_bpf.c                      |  19 +-
 net/xfrm/xfrm_interface_core.c                     |  22 +-
 net/xfrm/xfrm_ipcomp.c                             |   2 +-
 net/xfrm/xfrm_iptfs.c                              |  17 +-
 net/xfrm/xfrm_output.c                             |   5 +-
 net/xfrm/xfrm_policy.c                             |  56 ++-
 net/xfrm/xfrm_replay.c                             |  14 +-
 net/xfrm/xfrm_state.c                              | 122 +++--
 net/xfrm/xfrm_user.c                               |  28 +-
 scripts/Makefile.autofdo                           |   2 +
 scripts/Makefile.extrawarn                         |   1 +
 security/keys/trusted-keys/trusted_tee.c           |  86 +++-
 security/security.c                                |  14 +-
 security/selinux/hooks.c                           |   2 +
 security/selinux/xfrm.c                            |   3 +-
 sound/core/oss/pcm_oss.c                           |   3 +-
 sound/core/timer.c                                 |  50 +-
 sound/hda/codecs/realtek/alc269.c                  |   7 +-
 sound/soc/amd/yc/acp6x-mach.c                      |   7 +
 sound/soc/codecs/nau8822.c                         |   2 +
 sound/soc/codecs/tas2770.c                         |   9 +
 sound/soc/codecs/tas2770.h                         |  10 +
 sound/soc/fsl/fsl_asrc.c                           |   2 +-
 sound/soc/fsl/fsl_asrc_dma.c                       |  46 +-
 sound/soc/fsl/fsl_asrc_m2m.c                       |  15 +-
 sound/soc/fsl/fsl_easrc.c                          |   2 +-
 sound/usb/endpoint.c                               |  12 +-
 sound/usb/fcp.c                                    |   7 +-
 tools/bootconfig/main.c                            | 136 +++--
 tools/bootconfig/test-bootconfig.sh                |  17 +-
 tools/lib/bpf/libbpf.c                             |  17 +-
 .../bpf/prog_tests/percpu_array_inner_map.c        |  57 +++
 .../selftests/bpf/progs/verifier_may_goto_1.c      |   1 +
 tools/testing/selftests/cgroup/test_cpuset_prs.sh  |  13 +
 tools/testing/selftests/ublk/Makefile              |   3 +-
 tools/virtio/virtio-trace/trace-agent.c            |   2 +-
 tools/virtio/virtio_test.c                         |   2 +-
 virt/kvm/kvm_main.c                                |  57 ++-
 virt/kvm/kvm_mm.h                                  |   2 +
 virt/kvm/pfncache.c                                |  12 +
 586 files changed, 8801 insertions(+), 4177 deletions(-)


