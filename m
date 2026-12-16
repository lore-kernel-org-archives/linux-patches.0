Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432853;
	b=wR4hjxXPDE466atzXzueRxJTRT4/+2P9jb27dfqpYqlQeal2SV22a96Eb8QIHMz/C/mx
	 Y1zNmv6rEdSDWIchawcykHgXnW6m4gVgi+0nQ9W9tT2nvcqrTy+JUYgHGOMfQYGGz43Ly
	 dZh0M3EkApp/PdNY/09n9t5T4QXnHevwKRWdSvaZvNsJcCtYYPQ8CHO8QfQpuFWEifoB2
	 2OCfPYJqBzgb2bSXrZNe1lB0LFi0KNAP8AxLE2JlwgWwlqWmG3iQeL03iK3POIlZVdbhd
	 +bHcVyIfislYQScwe/ozZZlrGTv6skIEsezZhsq7yXj1GxVWP+0h5wYls9k3UMWloPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=kvt1dlGM3N0rHwFTWsVWa2jmjkwLr1+CjQCxtM/50iM=;
	b=IpKSSbhiVbS9aFRr5mxLpkv1gBfjp/bbfuqFDUm1QZS6N87wpx6qui8cEXiGdmg+JlCN
	 OvJWpgziwXWGI/f91nX+gxOW7JD7P2v1nP1NaFXfKL4I2/NYmJSl1VHjkyby6yr3l82VO
	 9Q6xdjwdlw4/mFCw5wlkbN94N8mjB8w5QLhKwMJ39H0Oo97pjANfP0MpTqhIrjZcKLN5O
	 nY9klBOaPjADRlPlboNuH0Gibs/6TgwZjUppLdc+m42BQ882brd9P9E97Op2qkxDzd9Z+
	 q9Lln0bQF2vjn3X4KmDEStHGDxXXZ1ohYZUpjIY+gtGzxbWY0iJQ9JzJHw/eDD1azsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEyAftX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCD9606A320;
	Wed, 16 Dec 2026 14:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gEyAftX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDFA1F00936;
	Wed, 16 Dec 2026 14:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432852;
	bh=kvt1dlGM3N0rHwFTWsVWa2jmjkwLr1+CjQCxtM/50iM=;
	h=From:To:Cc:Subject:Date;
	b=gEyAftX3/ghQYyNHzh9X+XmXVngoMd96W5jfbTdYq2oKnlSMwvvx7mhLLdO/c0j76
	 +908KVHpAsAEG9kmgqjdVkbqINHKdguKlTP+C8axmKhqgogjJktcJtUV/ZP94VaWlL
	 F/VR++A7B8d/ikEq4V4gZyLEM48CkiCABWAZ0wgc=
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
Subject: [PATCH 6.12 000/747] 6.12.123-rc1 review
Date: Wed, 16 Dec 2026 15:41:10 +0100
Message-ID: <20261216145305.510565757@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-6.12.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 6.12.123-rc1
X-KernelTest-Deadline: 2026-12-18T14:53+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 6.12.123 release.
There are 747 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 6.12.123-rc1

Amaan Cheval <amaan.cheval@gmail.com>
    gve: do not verify the XDP configuration on program or pool removal

Michail Andreas Michalopoulos <mike.michalo@gmail.com>
    smb: compress: fix LZ77 match length on big-endian

Eduard Zingerman <eddyz87@gmail.com>
    bpf: Simplify sanitize_err() signature

ZhangGuoDong <zhangguodong@kylinos.cn>
    smb: client: fix file name conversion on big-endian systems

Zhenwen Liang <zhenwenliang@google.com>
    smb: client: use clear_and_wake_up_bit() for the inode flag bits

Stefan Metzmacher <metze@samba.org>
    smb: client: use a counter for the nonce of encrypted messages

Elkin Cruz <elkin@google.com>
    smb: client: unlock reconnect_mutex before putting session on terminate

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    smb: client: fix shift of SID authority[0] in sid_to_key_str()

koraynilay <koray.fra@gmail.com>
    ksmbd: fix negative timestamps being saved to disk

koraynilay <koray.fra@gmail.com>
    ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()

Stephen Smalley <stephen.smalley.work@gmail.com>
    selinux: check FILE__MAP when rechecking remapped backing files

Petr Vaganov <petrvaganoff@gmail.com>
    selinux: fix uninit-value in selinux_socket_connect_helper()

Christian Göttsche <cgzones@googlemail.com>
    selinux: zero-initialize permission name array in masked av dump

Christian Göttsche <cgzones@googlemail.com>
    selinux: restore the context string on -ESTALE retry

Ziyang Guo <guoziyang25@nudt.edu.cn>
    selinux: recheck backing files on remap_file_pages()

Christian Göttsche <cgzones@googlemail.com>
    selinux: prevent stale AVC insertions after policy changes

Christian Göttsche <cgzones@googlemail.com>
    selinux: keep pending boolean values across policy loads

Christian Göttsche <cgzones@googlemail.com>
    selinux: do not cache permissive grants after enabling enforcing mode

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: wake up blocked senders when no sf left

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: keep an orphan while it can send its data

Yuwei Chen <2522445001@qq.com>
    pmdomain: samsung: fix device node leak in exynos_pd_probe()

Yuho Choi <oss.patchbox@gmail.com>
    pmdomain: renesas: rcar-sysc: Fix CPG/MSTP node reference leak

Guangshuo Li <lgs201920130244@gmail.com>
    pmdomain: imx: gpc: remove all initialized power domains

Dario Binacchi <dario.binacchi@amarulasolutions.com>
    pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure

Anfernee Cao <anferneemelokc5@gmail.com>
    pmdomain: core: clear states after freeing them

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

Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
    misc: fastrpc: fix NULL rpdev dereference when session alloc fails

Anandu Krishnan E <anandu.e@oss.qualcomm.com>
    misc: fastrpc: drop the DSP-response reference on channel removal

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

Guixin Liu <kanie@linux.alibaba.com>
    nvme: trace the Set Features Save bit from the right position

Guixin Liu <kanie@linux.alibaba.com>
    nvme: mask the status before checking for Host Identifier Inconsistent

Guixin Liu <kanie@linux.alibaba.com>
    nvme: guard nvme_strlen() against all-space strings

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme: bound the reservation report retry loop

Zhenwen Liang <zhenwenliang@google.com>
    nvme-tcp: avoid overflow in the R2T length check

Shao Mingyin <shao.mingyin@zte.com.cn>
    nvme-fc: initialize I/O queues added during reconnect

Guixin Liu <kanie@linux.alibaba.com>
    nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()

SJ Park <sj@kernel.org>
    mm/damon/core: make kdamond freezable

Yifan Feng <evanfengff@gmail.com>
    mm/damon/core: do not overwrite wmarks.activated in damos_commit()

Jernej Skrabec <jernej.skrabec@gmail.com>
    mmc: sunxi: Report manual stop errors correctly

Samarth Narang <samarth.colleges@gmail.com>
    mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped

Hans de Goede <johannes.goede@oss.qualcomm.com>
    mmc: sdio: Set acpi_device.power.flags.ignore_parent flag on sdio_func companion

Christophe Kerello <christophe.kerello@foss.st.com>
    mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC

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

BeaCox <0xbeac@gmail.com>
    mmc: dw_mmc: drain bh_work on host removal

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

Lee Jones <lee@kernel.org>
    i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer

Tanmay Jagdale <tanmay@marvell.com>
    i2c: octeon: Fix infinite loop in clock divisor calculation

Benjamin Marzinski <bmarzins@redhat.com>
    dm-raid: only requeue bios when dm is suspending

Benjamin Marzinski <bmarzins@redhat.com>
    md/raid5: Fix UAF on IO across the reshape position

Nilesh Javali <njavali@marvell.com>
    scsi: qla2xxx: Take the port from ISP control/status

Mario Limonciello <mario.limonciello@amd.com>
    Revert "ata: ahci: force 32-bit DMA for JMicron JMB582/JMB585"

Emil Tsalapatis <emil@etsalapatis.com>
    bpf: Make perf_event_read_output accessible in all program types.

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_easrc: fix lock leak in release_context()

Ye Weihua <yeweihua4@huawei.com>
    ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Use pm_runtime_get_sync() during probe

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos5-subcmu: Defer probe until power domains are available

Marek Szyprowski <m.szyprowski@samsung.com>
    clk: samsung: exynos-audss: Propagate -EPROBE_DEFER from input clocks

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

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: serialize receive permission checks with IPC_SET

Hyunho Song <songhh06101@gmail.com>
    ipc/msg: keep expelled receivers from taking new messages

Maoyi Xie <maoyixie.tju@gmail.com>
    ieee802154: look up the wpan_phy dump ifindex in the caller's netns

Anh Nguyen Hoang <anhnh.4work@gmail.com>
    devlink: fix bus name copy size in notify filter set

Patrick Delaunay <patrick.delaunay@foss.st.com>
    cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported

Shakeel Butt <shakeel.butt@linux.dev>
    cgroup: don't lose a task in css_task_iter when a migration fails

Ido Schimmel <idosch@nvidia.com>
    bridge: mcast: Fix source list rollback on failure

Roman Gushchin <roman.gushchin@linux.dev>
    6lowpan: fix netdev_priv() type confusion in lowpan_event()

Johan Hovold <johan@kernel.org>
    tty: reset ldisc to N_TTY on reopen after hangup

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Let the reader spin on head page update

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Avoid reader_lock deadlock during panic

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

Mika Westerberg <mika.westerberg@linux.intel.com>
    thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY

Lee Jones <lee@kernel.org>
    thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure

Lee Jones <lee@kernel.org>
    thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exact()

Lee Jones <lee@kernel.org>
    thermal: int3400: Clean up ODVP attributes after unregistering thermal zone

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
    usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.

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

Anuj Bolewar <bolewara@gmail.com>
    usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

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

Jerome Mohm <jrmmhm.kernel@eldare.de>
    vsock/bpf: do not count psock->ingress_skb as data to read

Pengfei Zhang <zhangfeionline@gmail.com>
    workqueue: Fix stall on pending pwq with no inactive work items

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/oa: Ignore a HW tail pointer outside the OA buffer

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

Luděk Habarta <habarta.ludek@gmail.com>
    drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Beomseok Kim <dilddream31@gmail.com>
    drm/nouveau: Clear fence channel in no-signaling path

Frédéric Mahé <frederic.mahe@cirad.fr>
    drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm: Fix sched_prio inversion within a ring

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/a6xx: Fix GMU shutdown idle check

Jie Zhang <jie.zhang@oss.qualcomm.com>
    drm/msm/devfreq: Record idle_time at GPU idle onset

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

Krzysztof Karas <krzysztof.karas@intel.com>
    drm/i915/gem: Free sg table on failure to acquire second folio

Ankit Nautiyal <ankit.k.nautiyal@intel.com>
    drm/i915/dsc: Fix QP table index calculation for bpp selection

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/etnaviv: Release context id on failure

Changyul Lee <lcy8047@gmail.com>
    drm/amdkfd: lock event_mutex while counting events for CRIU

Zhu Lingshan <lingshan.zhu@amd.com>
    drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Felix Kuehling <felix.kuehling@amd.com>
    drm/amdkfd: Check ownership of device pages for DMA mapping

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: return the memory violation data to the debugger

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs

Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>
    drm/amdgpu: wait for queued user submissions at suspend

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: reject userptr BOs at address 0

Philipp Stanner <phasta@kernel.org>
    drm/amdgpu: Fix timestamp misordering

Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
    drm/amdgpu: Fix potential stale ACP domain on initialization failure

chong li <chongli2@amd.com>
    drm/amdgpu: post the ASIC after the reset done at init time

Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
    drm/amdgpu: fix NULL deref in error path

Thomas Zimmermann <tzimmermann@suse.de>
    drm/ast: Add an option to disable Write-Combine

Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>
    drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Zhikai Zhai <zhikai.zhai@amd.com>
    drm/amd/display: Power up eDP when detect link

Michael Strauss <michael.strauss@amd.com>
    drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Heikki Krogerus <heikki.krogerus@linux.intel.com>
    usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
    xfrm: fix selector matching for IPv6 atomic fragments

Nicolas Dichtel <nicolas.dichtel@6wind.com>
    net: remove '__' from __skb_flow_get_ports()

Nicolas Dichtel <nicolas.dichtel@6wind.com>
    skbuff: kill skb_flow_get_ports()

Pengpeng Hou <hppiscas@163.com>
    hwmon: (pmbus/ltc4286) support building the sensor as a module

Chris Mason <mason@kernel.org>
    bpf: Destroy inode storage after an RCU grace period

Haoxiang Li <haoxiang_li2024@163.com>
    drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
    drm/xe/guc: Sanity check GuC-reported hwconfig table size

Matthew Brost <matthew.brost@intel.com>
    drm/xe: Bump the LRU on a successful page fault

Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
    drm/xe/guc: Scale suspend wait timeout with preempt timeout

Mani Tofigh <mt4022@columbia.edu>
    net: don't leave napi->timer queued when deleting a napi

Andreas Kemnade <andreas@kemnade.info>
    gpio: tc358762: fix reset gpio handling

Linus Walleij <linusw@kernel.org>
    ASoC: wsa881x: Move custom workaround to gpiolib-of

Liu Ying <victor.liu@nxp.com>
    drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()

David Hildenbrand (Arm) <david@kernel.org>
    mm/hugetlb: charge the copy made at fork to the parent

Ding Feng <dingf3ng@gmail.com>
    statmount: retry an overflowed seq buffer before any other check

Breno Leitao <leitao@debian.org>
    iomap: don't update i_size of block devices on buffered write

Florian Westphal <fw@strlen.de>
    netfilter: conntrack: limit master chain depth

Jianbo Liu <jianbol@nvidia.com>
    xfrm: Serialize offload stats updates with x->lock

Kyuwon Cho <kyuwoncho18@gmail.com>
    sctp: pick the AUTH key by the data chunk type that is sent

Wenbo Sun <sunwenbo@cmss.chinamobile.com>
    ipvlan: update port flags only after ipvlan_set_port_mode() succeeds

Mark Korenberg <socketpair@gmail.com>
    btrfs: zoned: finish the zones of a relocated block group

Andrey Misiurov <amisiurov@cloudlinux.com>
    ieee802154: keep the original error after a netns rollback

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: refuse an inexact drive strength in milliamperes

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: send the settings without argument as enabled

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: report an off setting as not set

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: send the drive strength in microamperes

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length

Simon Mikuda <simon.mikuda@streamunlimited.com>
    Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open

Fei Shao <fshao@chromium.org>
    drm/mediatek: Validate gamma_lut size

Luca Leonardo Scorcia <l.scorcia@gmail.com>
    drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE

Cen Zhang <zzzccc427@gmail.com>
    xfrm: hold migrated states through rollback

William A. Kennington III <william@wkennington.com>
    USB: cdc-acm: refuse writes after disconnect

Mario Limonciello <mario.limonciello@amd.com>
    PCI: Cache bridge firmware secondary bus number

Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
    PCI: Add dword #defines for Bus Number + Secondary Latency Timer

Ryan Brue <ryanbrue.dev@gmail.com>
    drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix incorrect pull-up reporting

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied

Haipeng Lin <jimmie.lin@gmail.com>
    pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    pinctrl: qcom: fix a use-after-free bug in system shutdown path

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: tps6586x: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: twl6040: Fix firmware node reference count underflow

Dmitry Torokhov <dmitry.torokhov@gmail.com>
    gpio: cros-ec: Fix firmware node reference count underflow

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: fix one-byte overflow in lookup entry key show

Lin Tzu Yang <rongh7426@gmail.com>
    gpio: virtuser: report the right dev_name before the device is live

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

Philipp Stanner <phasta@kernel.org>
    dma-buf: dma-fence: Fix timestamp misordering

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
    arm64: tegra: Override ethernet FIFO sizes on Tegra194

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: mm: Add an ISB after remapping the KPTI page-table slot

Fuad Tabba <fuad.tabba@linux.dev>
    arm64: pi: Add an ISB after mapping the FDT in the initial ID map

Daniel Wade <danjwade95@gmail.com>
    scsi: target: iscsi: Queue login_work under sk_callback_lock

John Garry <john.garry@linux.dev>
    scsi: core: Clear cmd->flags for terminal queuing error

Yaohan Li <shunsheng1218@gmail.com>
    scsi: ufs: core: Disable exception work before removing hwmon

Louis Sautier <sautier.louis@gmail.com>
    scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Weibin Liu <liuwb@xiaopeng.com>
    scsi: mpt3sas: Validate data_out size before SMP link-reset check

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Weidong Wang <weidongw@illinois.edu>
    scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Laurence Oberman <loberman@redhat.com>
    scsi: scsi_dh_alua: Set handler_data before alua_initialize()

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

Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
    hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Pengpeng Hou <hppiscas@163.com>
    hwmon: (xdp710) export the OF module alias

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (emc2305) fix division by zero for a small tach reading

Shirong Zhao <shxzhaosr@163.com>
    hwmon: (tmp513) avoid divide by zero from rounded-down current LSB

Praneeth Balasubramanian <praneethb2002@gmail.com>
    hwmon: (it87) Lock the device while reading the temperature sensor type

Guenter Roeck <linux@roeck-us.net>
    hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices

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

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: reject socket options while a transfer is active

Oliver Hartkopp <socketcan@hartkopp.net>
    can: bcm: copy the CAN frames outside of lock_sock()

Oliver Hartkopp <socketcan@hartkopp.net>
    can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state

Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>
    can: flexcan: Fix probing for m68k/coldfire

Marc Kleine-Budde <mkl@pengutronix.de>
    can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory over USB

J Sangster <jdsangster24@gmail.com>
    ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap

Ismaïl Bahloul <ismail@ismailbahloul.com>
    ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits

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

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails

Tzung-Bi Shih <tzungbi@kernel.org>
    Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: MGMT: Retain the selected legacy advertising schedule ID

Ruide Cao <caoruide123@gmail.com>
    l2tp: revalidate IPv6 flowlabel after ancillary data

Todd Freed <toddfreed@meta.com>
    ipv4: icmp: don't quote decrypted payload in icmp errors

Todd Freed <toddfreed@meta.com>
    ipv6: don't send redirects for decrypted skbs

Todd Freed <toddfreed@meta.com>
    ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors

Ruide Cao <caoruide123@gmail.com>
    ipv6: raw: revalidate flowlabel after ancillary data

Vincent Jardin <vjardin@free.fr>
    ipv6: check the scope of the best source address candidate in a VRF

Ruide Cao <caoruide123@gmail.com>
    ipv6: udp: revalidate flowlabel after ancillary data

Xiang Mei <xmei5@asu.edu>
    udp: unlink GSO segments before per-segment receive

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    memory: atmel-ebi: Disable SMC clock on probe failure

Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
    memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal

Runyu Xiao <runyu.xiao@seu.edu.cn>
    memory: fsl_ifc: guard optional NAND IRQ cleanup

Jingyi Sun <1045704958@qq.com>
    sched/pelt: Avoid 32-bit overflow in accumulate_sum()

Fernand Sieber <sieberf@amazon.com>
    sched/deadline: Don't charge core-sched forced idle to the DL servers

Ibrahim Elshahed <lshahed@amazon.de>
    sched/core: Clear a stale rq->core_pick after dequeue

Ibrahim Elshahed <lshahed@amazon.de>
    sched/core: Don't take the idle fast path while the core is forced idle

Artem Utkin <thesame.personal@gmail.com>
    ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi card

Miroslav Cimerman <mc@raidlab.org>
    btrfs: zoned: skip missing devices when releasing active zone reservations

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

lty <781735889@qq.com>
    ext4: propagate errors from fast commit block cleanup

shuo chen <1289151713@qq.com>
    ext4: fix WARNING in ext4_journalled_invalidate_folio

lty <781735889@qq.com>
    ext4: propagate errors from fast commit i_blocks replay

guolingxing <guolingxing@tju.edu.cn>
    ext4: check return value of blkdev_issue_flush() when initializing inode tables

lty <781735889@qq.com>
    ext4: propagate errors from fast commit bitmap rebuild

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

guolingxing <guolingxing@tju.edu.cn>
    ext4: fix buffer_head leak in ext4_ind_map_blocks() error path

Kaixuan Li <kaixuanli0131@gmail.com>
    ext4: don't read past the UAPI struct in GROUP_ADD

Lukas Czerner <lukas@czerner.cz>
    ext4: fix failed migrate freeing extent tree blocks

Jiaming Zhang <r772577952@gmail.com>
    ext4: clear in-inode xattr space before adding the first xattr

guolingxing <guolingxing@tju.edu.cn>
    ext4: record writeback error when discarding pages on failed delalloc

Daejun Park <daejun7.park@samsung.com>
    ext4: don't cache unzeroed blocks as written after a failed zeroout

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

guolingxing <guolingxing@tju.edu.cn>
    ext4: report unwritten extent conversion failures as writeback errors

Zhang Yi <yi.zhang@huawei.com>
    ext4: fix extent status cache clearing when truncating inline data

Peter Zijlstra <peterz@infradead.org>
    perf: Fix perf_remove_from_context() event scheduling

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: test emptying tree while RCU reading

Dimitris Charisis <dchar@cslab.ece.ntua.gr>
    test_maple_tree: test maple_range_64 node in RCU mode

Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
    fs/ntfs3: disable readahead for compressed files

Bommu Krishnaiah <krishnaiah.bommu@intel.com>
    drm/xe/oa: Zero OA buffer at allocation

Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
    mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()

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

Kyle Zeng <kylebot@openai.com>
    tracing: Restrict perf filters that read kernel strings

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

Simon Schippers <simon.schippers@tu-dortmund.de>
    veth: wake the peer txq when deleting NAPI

Simon Schippers <simon.schippers@tu-dortmund.de>
    veth: wake a stopped peer txq beyond real_num_tx_queues

Jiawen Liu <1298662399@qq.com>
    gpio: omap: handle debounce clock preparation failure

Omar Ramadan <omar@blockcast.net>
    amt: make pre-query report drops visible

Omar Ramadan <omar@blockcast.net>
    amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP

Changyul Lee <lcy8047@gmail.com>
    net/mlx5e: Hold sync_lock while resetting VXLAN ports

Guangshuo Li <lgs201920130244@gmail.com>
    zonefs: check multiplication overflow in zonefs_fname_to_fno()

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

Jeremy Dean Clifton <deaner92@yahoo.com>
    Bluetooth: hci_sync: Disable connection works before draining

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

Alison Schofield <alison.schofield@intel.com>
    cxl/region: Reject a repeat write of an endpoint decoder to targetN

Davidlohr Bueso <dave@stgolabs.net>
    cxl/region: Restore a target's position from its slot after sorting

Ben Grisdale <bengris32@protonmail.ch>
    regulator: tps65132: Fix incorrect bits for VNEG/VPOS discharge

Valerio Setti <vsetti@baylibre.com>
    ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
    ASoC: add common snd_soc_ret() and use it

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

Platon Miller <platon.ksenzenkokk@gmail.com>
    nvme-pci: merge duplicate 1d97:2263 entries in nvme_id_table

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: reject invalid write-protect feature values

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    nvmet: clean up DH group state on initialization failure

Sreeraj S Kurup <sreekuttan2156239@gmail.com>
    ALSA: compress: Set metadata_set only after successful callback

Luigi Santivetti <luigi.santivetti@imgtec.com>
    drm/imagination: use appropriate poll function for non-iomem

Julian Anastasov <ja@ssi.bg>
    ipvs: do not create conns from packets with port 0

Julian Anastasov <ja@ssi.bg>
    ipvs: update flags and seqs in backup server under lock

Henry Martin <bsdhenrymartin@gmail.com>
    bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read

Sergei Nizovtsev <snizovtsev@cloudlinux.com>
    bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
    accel/qaic: Harden checks in BO execute and wait IOCTLs

Clément Le Goffic <clegoffic@baylibre.com>
    pinctrl: scmi: map the schmitt trigger enable to its SCMI type

Emil Tsalapatis <emil@etsalapatis.com>
    bpf: Use dedicated workqueue for freeing BPF programs

Uros Bizjak <ubizjak@gmail.com>
    bpf: Include <linux/prandom.h> instead of <linux/random.h>

Bo Cao <treebacker@foxmail.com>
    bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()

Amir Abudubai <amirabudubai@gmail.com>
    Bluetooth: L2CAP: Fix size check for receive buffer space

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Drop the command's sk reference

Chun-Yi Lee <jlee@suse.com>
    Bluetooth: SMP: Fail if local and remote public key X coords match

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Remove an advertising set by its handle

Weihong Guan <weihong.guan@gmail.com>
    Bluetooth: hci_sync: Set random address on the set's handle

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

Chris Mason <mason@kernel.org>
    iomap: don't punch delalloc under a dirty EOF block

Nickolai Zeldovich <nickolai@csail.mit.edu>
    xarray: clear the new head's parent before freeing the old head

Paul Moses <p@1g4.org>
    perf record: Skip affinity for per-thread mmap buffers

Ian Rogers <irogers@google.com>
    perf jevents: Don't encode MSRs with no value

TAKANO Mitsuhiro <takano32@gmail.com>
    perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT

Gu Bin <gubin@cmss.chinamobile.com>
    perf hist: Fix branch_info index for sample weight

Li RongQing <lirongqing@baidu.com>
    perf intel-bts: Free the old snapshot reference array after growing it

Li RongQing <lirongqing@baidu.com>
    perf intel-pt: Free the old snapshot reference array after growing it

Andrew Stellman <astellman@stellman-greene.com>
    nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs

Avi Weiss <thnkslprpt@gmail.com>
    nvme-tcp: wait for in-flight TLS handshake callback

Yuho Choi <oss.patchbox@gmail.com>
    nvme-pci: shut down the controller if disabling the HMB fails on suspend

Nickolai Zeldovich <nickolai@csail.mit.edu>
    riscv: mm: Define PAGE_KERNEL_RO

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

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_STAT_DEL with its own command

Nikolaos Gkarlis <nickgarlis@gmail.com>
    RDMA/nldev: Reply to RDMA_NLDEV_CMD_PORT_GET with its own command

Jacob Moroni <jmoroni@google.com>
    RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

Jacob Moroni <jmoroni@google.com>
    RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures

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

Daniel Schaefer <dhs@frame.work>
    iio: light: hid-sensor-als: Don't read past the end of short fields

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: adc: mcp3564: reject devices without match data

Arka Mondal <arka@arkamondal.net>
    iio: dac: ad5758: Fix the 4 mA to 20 mA current range

Arnav Kapoor <kapoorarnav43@gmail.com>
    iio: common: cros_ec_sensors: use sensor_scale union member for CALIBSCALE

Adriana Kobylak <anoo@us.ibm.com>
    tools/bootconfig: Makefile: Create destination directory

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

Andrea Mayer <andrea.mayer@uniroma2.it>
    ipv6: rpl: unclone the skb before modifying the packet

Andrea Mayer <andrea.mayer@uniroma2.it>
    ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()

Zhenwen Liang <zhenwenliang@google.com>
    tracing: Order var_set against the variable value in tracing_map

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

Joe Damato <joe@dama.to>
    bnxt_en: check HWRM response if completion never arrives

Joe Damato <joe@dama.to>
    bnxt_en: return the RING_FREE status to callers

Michael Chan <michael.chan@broadcom.com>
    bnxt_en: Refactor TX ring free logic

Pengpeng Hou <hppiscas@163.com>
    drm/stm: select REGMAP_MMIO

Sungwoo Kim <iam@sung-woo.kim>
    ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Przemek Kitszel <przemyslaw.kitszel@intel.com>
    ice: lock VF config while changing its MSI-X vector count

Jacob Keller <jacob.e.keller@intel.com>
    ice: avoid rebuilding if MSI-X vector count is unchanged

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

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_ocf: Fix calculation GDS values length

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp_tty: Bail out on invalid GDS entry

Alexander Egorenkov <egorenar@linux.ibm.com>
    s390/sclp: Bail out on invalid GDS entry

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Correct wscale mismatch in tcp_acceptable_seq().

Jingxuan Xie <jingxuanxie@deeproute.ai>
    af_packet: prepare the virtio header before reserving an RX frame

Tariq Toukan <tariqt@nvidia.com>
    net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure

William Tu <witu@nvidia.com>
    net/mlx5e: Use regular ICOSQ for triggering NAPI

William Tu <witu@nvidia.com>
    net/mlx5e: Move async ICOSQ lock into ICOSQ struct

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Skip active TFO blackhole detection for passive sockets.

Miklos Szeredi <mszeredi@redhat.com>
    virtiofs: retry request submission from the worker on -ENOMEM

Lorenzo Golluscio <gollusciolorenzo@gmail.com>
    ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Lee Shawn C <shawn.c.lee@intel.com>
    drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending stream messages

Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
    drm/i915/pxp: access the component data under lock when sending IO messages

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

Dragos Tatulea <dtatulea@nvidia.com>
    net/mlx5: Fix RoCE steering use-after-free on eswitch mode change

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    rds: free zerocopy cookies when the socket is destroyed

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().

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

Yifan Feng <evanfengff@gmail.com>
    erofs: keep the current mount options on remount

Risto Pajula <or.pajula@gmail.com>
    drm/nouveau/fifo: use global nonstall event on legacy FIFO

Jinke Han <jinkehan@didiglobal.com>
    x86/kprobes: Fix boundary check in insn_jump_into_range()

Pufan Jin <cyan2254650260@gmail.com>
    drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Serialize IPsec netevent MAC snapshots

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Copy back only replay_esn after an IPsec ESN update

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Fix IPsec SA modify/stats update race

Jianbo Liu <jianbol@nvidia.com>
    net/mlx5e: Stop counting packets dropped by IPsec RX SA rules

Moshe Shemesh <moshe@nvidia.com>
    net/mlx5: fs, add counter object to flow destination

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5: hw counters: Replace IDR+lists with xarray

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5: hw counters: Use kvmalloc for bulk query buffer

Cosmin Ratiu <cratiu@nvidia.com>
    net/mlx5: hw counters: Make fc_stats & fc_pool private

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

Maciek Machnikowski <maciej.machnikowski@intel.com>
    ice: ptp: serialize E825 PHY timer start with PTP lock and incval

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: check for halted host before accessing virt devices in xhci_check_args()

Liyin Zhang <liyin.zhang.cn@windriver.com>
    spi: spi-zynqmp-gqspi: Initialize padding in partial TX FIFO words

Mike Rapoport (Microsoft) <rppt@kernel.org>
    s390/kdump: Write protect the crash kernel memory by its virtual address

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs: ufs-sprd: Fix vdd-mphy regulator leak on probe failure and remove

Kyuwon Cho <kyuwoncho18@gmail.com>
    wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA

Ian Rogers <irogers@google.com>
    wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver

Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
    wifi: mac80211: Handle AP_VLAN in station link changes

Eduard Zateev <hackerowskiy@gmail.com>
    wifi: mac80211: use owner vif for AP VLAN station TXQs

MD Danish Anwar <danishanwar@ti.com>
    arm64: dts: ti: k3-j722s-evm: Fix USB2.0_MUX_SEL hog polarity for Type-C

Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
    tee: optee: allocate a bitmap for all valid notification keys

Sven Eckelmann <sven@narfation.org>
    batman-adv: clear skbuff timestamp on send

Jens Axboe <axboe@kernel.dk>
    io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Pavel Begunkov <asml.silence@gmail.com>
    io_uring: don't vmap single page regions

Pavel Begunkov <asml.silence@gmail.com>
    io_uring/rsrc: export io_check_coalesce_buffer

Tomás Senart <ts@perfloop.ai>
    io_uring/net: recheck buffer exhaustion after bundled receives

Jens Axboe <axboe@kernel.dk>
    io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop

Namjae Jeon <linkinjeon@kernel.org>
    ksmbd: fix durable reconnect context parsing

ChenXiaoSong <chenxiaosong@kylinos.cn>
    smb: move create_durable_reconn to common/smb2pdu.h

Alex Williamson <alex.williamson@nvidia.com>
    vfio: Reject a second cdev open before mutating shared device state

ZhaoJinming <zhaojinming@uniontech.com>
    Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()

Eric Dumazet <edumazet@google.com>
    ipv6: fix potential UAF caused by ip6_forward_proxy_check()

Frank Sorenson <sorenson@redhat.com>
    smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2

Maíra Canal <mcanal@igalia.com>
    drm/v3d: Serialize the scheduler timeout handlers

Maíra Canal <mcanal@igalia.com>
    drm/v3d: Fix return if scheduler initialization fails

Keith Busch <kbusch@kernel.org>
    blk-mq: set RQF_USE_SCHED when the operation is known

David Collin <davidcollin899@gmail.com>
    usb: dwc3: host: fix dangling xhci pointer on init failure

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC

Marek Szyprowski <m.szyprowski@samsung.com>
    usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit

Matthieu Baerts (NGI0) <matttbe@kernel.org>
    mptcp: push queued data on subflows falling back at the handshake

Tejun Heo <tj@kernel.org>
    workqueue: Fix drain_workqueue() missing work items chained across pwqs

Tina Zhang <zhang_wei@open-hieco.net>
    x86/cpu/hygon: Work around XSAVES Erratum 1386

Zihan Xi <zihanx@nebusec.ai>
    xfrm: espintcp: select receive path by skb protocol

Jeff Barnes <jeffbarnes@linux.microsoft.com>
    tracing/user_events: Fail fork when event state duplication fails

Zhiling Zou <zhilinz@nebusec.ai>
    xfrm: ipcomp: account full fragment pages in truesize

Jason Xing <kerneljasonxing@gmail.com>
    xsk: set network header on skb at generic transmit

Steven Rostedt <rostedt@goodmis.org>
    tracing/probes: Zero out faulted dereferenced fields

Kuniyuki Iwashima <kuniyu@google.com>
    neighbour: Enforce min/max to NDTPA_INTERVAL_PROBE_TIME_MS.

Kuniyuki Iwashima <kuniyu@google.com>
    af_unix: Unify scc_index when finalising SCC in __unix_walk_scc().

Nhat Tran <nhat.tranminhk2@gmail.com>
    watchdog: core: Don't report time left for a stopped watchdog

Dominik Maier <dmnk@google.com>
    mptcp: gate diag sequence counters on CAP_NET_ADMIN

Atish Patra <atishp@meta.com>
    x86/entry: Make SafeRET robust also against NMIs

Yehyeong Lee <yhlee@isslab.korea.ac.kr>
    scsi: target: iscsi: Run the Time2Retain handler in process context

Henry Martin <bsdhenrymartin@gmail.com>
    mm: report all-zero cachestat for DAX mappings

Aditya Prakash Srivastava <aditya.ansh182@gmail.com>
    ext4: use fsdata to track inline data write state and fix race

Josef Bacik <josef@toxicpanda.com>
    blk-mq: set up a queue under tag_list_lock

Ming Lei <ming.lei@redhat.com>
    block: move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue()

Johannes Berg <johannes.berg@intel.com>
    wifi: cfg80211: get the wiphy out of a dying network namespace

Johannes Berg <johannes.berg@intel.com>
    wifi: cfg80211: undo netns switch if renaming the wiphy fails

Johannes Berg <johannes.berg@intel.com>
    wifi: cfg80211: restore netns_immutable on failures

Yuchao Zhang <ndaugoing@gmail.com>
    wifi: mac80211: drop oversized fragments to avoid extra_len overflow

Yao Sang <sangyao@kylinos.cn>
    nvme: fix command effects log lifetime for multipath heads

Johannes Berg <johannes.berg@intel.com>
    wifi: mac80211: only operate on TDLS peers in the TDLS code

Ard Biesheuvel <ardb@kernel.org>
    arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h

Ard Biesheuvel <ardb@kernel.org>
    xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Melbin K Mathew <mlbnkm1@gmail.com>
    fbdev: serialize mode sysfs access with lock_fb_info()

Melbin K Mathew <mlbnkm1@gmail.com>
    fbdev: clear fb_info->mode before deleting a videomode

Melbin K Mathew <mlbnkm1@gmail.com>
    fbdev: bound mode sysfs output to the sysfs buffer

Eric Dumazet <edumazet@google.com>
    netlink: do not free nlk->groups while lockless readers can use it

Pablo Neira Ayuso <pablo@netfilter.org>
    netfilter: nf_nat: unregister and release hooks on error

Nikolay Aleksandrov <razor@blackwall.org>
    net: bridge: vlan: fix bugs caused by switchdev deletion errors

Andrea Mayer <andrea.mayer@uniroma2.it>
    seg6: ensure packet data is writable before modifying SRH and IPv6 DA

Alice Mikityanska <alice@isovalent.com>
    net: ipv4: Fix UDP length overflow with PMTU discover and big MTU

Hungyu Lin <dennylin0707@gmail.com>
    block: fix discard alignment for non-power-of-two granularities

Christoph Hellwig <hch@lst.de>
    block: add a BIO_MAX_SIZE constant and use it

Vineet Gupta <vineet.gupta@linux.dev>
    kbuild: move gcc's -Wconstant-logical-operand to W=2

Christian Brauner <brauner@kernel.org>
    net: don't leak pidfds through a short SO_PEERPIDFD optlen

Christian Brauner <brauner@kernel.org>
    fhandle: only warn about disconnected directories

Wentao Guan <guanwentao@uniontech.com>
    inet: reject unhashed sockets during timewait purge

Christian Brauner <brauner@kernel.org>
    ipv4: use check_net()

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: use NOFS when allocating while splitting folios

Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
    mm: use PFN_PHYS() in phys_mem_access_prot()

David Hildenbrand (Arm) <david@kernel.org>
    mm/migrate: allocate destination folios before locking a batch

David Hildenbrand (Arm) <david@kernel.org>
    mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

Jinjie Ruan <ruanjinjie@huawei.com>
    net: hinic: Don't fail probe when firmware lacks rx-vlan-filter

Andrew Kreimer <algonell@gmail.com>
    net: hinic: Fix typo in dev_err message

Lin Tzu Yang <rongh7426@gmail.com>
    nvmet: fix one-byte overflow in configfs string show callbacks

Guixin Liu <kanie@linux.alibaba.com>
    nvmet-fc: skip hostport handling when the LLDD provides no hosthandle

Daniel Wagner <wagi@kernel.org>
    nvmet-fc: inline nvmet_fc_free_hostport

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

Christian Brauner <brauner@kernel.org>
    fs: reintroduce SB_I_MULTIROOT

Hyunwoo Kim <imv4bel@gmail.com>
    mptcp: fix use-after-free of the subflow context on the delegated list

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when copying skb frag references

David Hildenbrand (Arm) <david@kernel.org>
    net: skbuff: limit folio refcount when splicing from sockets

Michal Luczaj <mhal@rbox.co>
    net: splice: Drop unused @pipe

Chris Mason <mason@kernel.org>
    mm/migrate_device: fix ksmd oops on a migrated KSM page

Lorenzo Stoakes (ARM) <ljs@kernel.org>
    mm/migrate_device: fix use-after-free of the anon rmap

David Hildenbrand (Arm) <david@kernel.org>
    mm/huge_memory: flush dirty file PMDs before removing rmap

Christian Brauner <brauner@kernel.org>
    namespace: allow bind mounts of ephemeral procfs files again

David Hildenbrand (Arm) <david@kernel.org>
    mm/vmscan: flush deferred writable TLB entries before unlocking the folio

Daniel Wade <danjwade95@gmail.com>
    mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Henry Martin <bsdhenrymartin@gmail.com>
    net: initialize sk_peer_lock in cloned sockets

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: bound zone append to BIO_MAX_VECS segments

Christoph Hellwig <hch@lst.de>
    block: remove bio_add_zone_append_page


-------------

Diffstat:

 Documentation/bpf/map_sockmap.rst                  |   4 +-
 Documentation/networking/ip-sysctl.rst             |   4 +-
 Documentation/security/keys/core.rst               |   7 +-
 Documentation/watchdog/watchdog-parameters.rst     |   7 -
 Makefile                                           |   4 +-
 arch/arm/boot/dts/samsung/exynos4412-p4note.dtsi   |   1 +
 arch/arm64/boot/dts/nvidia/tegra194.dtsi           |   3 +
 arch/arm64/boot/dts/ti/k3-j722s-evm.dts            |   2 +-
 arch/arm64/include/asm/neon-intrinsics.h           |  24 +-
 arch/arm64/kernel/pi/map_kernel.c                  |   1 +
 arch/arm64/lib/Makefile                            |   3 +-
 arch/arm64/lib/xor-neon-init.c                     |  40 ++
 arch/arm64/lib/xor-neon.c                          |  48 +--
 arch/arm64/lib/xor-neon.h                          |  37 ++
 arch/arm64/mm/proc.S                               |   1 +
 arch/parisc/boot/compressed/vmlinux.lds.S          |   3 +
 arch/parisc/include/asm/uaccess.h                  |   5 +-
 arch/parisc/kernel/smp.c                           |  11 +-
 arch/parisc/kernel/unwind.c                        |  17 +
 arch/riscv/include/asm/pgtable.h                   |   1 +
 arch/s390/kernel/machine_kexec.c                   |   7 +-
 arch/x86/entry/entry_64.S                          |   8 +-
 arch/x86/include/asm/nospec-branch.h               |  86 ++--
 arch/x86/kernel/cpu/bugs.c                         |  39 --
 arch/x86/kernel/cpu/hygon.c                        |  27 ++
 arch/x86/kernel/kprobes/opt.c                      |   2 +-
 arch/x86/lib/retpoline.S                           |   6 +-
 block/bio.c                                        |  43 +-
 block/blk-lib.c                                    |  35 +-
 block/blk-merge.c                                  |   8 +-
 block/blk-mq.c                                     |  81 ++--
 block/mq-deadline.c                                |   2 +-
 drivers/accel/qaic/qaic_data.c                     |  16 +
 drivers/ata/ahci.c                                 |  14 -
 drivers/bluetooth/btintel.c                        |  11 +-
 drivers/bluetooth/btrtl.c                          |   9 +-
 drivers/bluetooth/h4_recv.h                        |   5 +
 drivers/bluetooth/hci_h4.c                         |   5 +
 drivers/bluetooth/hci_mrvl.c                       |  14 -
 drivers/bluetooth/hci_serdev.c                     |  46 ++-
 drivers/bluetooth/hci_vhci.c                       |   5 +
 drivers/char/mem.c                                 |   2 +-
 drivers/clk/samsung/clk-exynos-audss.c             |  33 +-
 drivers/clk/samsung/clk-exynos5-subcmu.c           |  27 +-
 drivers/cpuidle/cpuidle-psci-domain.c              |  10 +-
 drivers/cxl/core/region.c                          |  11 +-
 drivers/dma-buf/dma-fence.c                        |   9 +
 drivers/firmware/efi/efi-pstore.c                  |  39 +-
 drivers/firmware/efi/efi.c                         |   6 +-
 drivers/firmware/efi/libstub/arm64.c               |   1 +
 drivers/firmware/efi/vars.c                        |   4 +-
 drivers/gpio/gpio-cros-ec.c                        |  26 +-
 drivers/gpio/gpio-mvebu.c                          | 182 +++++----
 drivers/gpio/gpio-omap.c                           |  12 +-
 drivers/gpio/gpio-pca953x.c                        |  21 +-
 drivers/gpio/gpio-tps6586x.c                       |   3 +-
 drivers/gpio/gpio-twl6040.c                        |   3 +-
 drivers/gpio/gpio-virtuser.c                       |   4 +-
 drivers/gpio/gpiolib-cdev.c                        | 126 ++++--
 drivers/gpio/gpiolib-of.c                          |  15 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  32 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   2 +
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c             |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   1 +
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  50 ++-
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   6 +-
 .../gpu/drm/amd/display/dc/link/link_detection.c   |  15 +-
 .../gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c |   4 +
 .../drm/amd/display/dc/optc/dcn314/dcn314_optc.c   |   4 +
 .../gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c |   4 +
 drivers/gpu/drm/ast/Kconfig                        |   9 +
 drivers/gpu/drm/ast/ast_mm.c                       |  13 +
 drivers/gpu/drm/bridge/nwl-dsi.c                   |   6 +-
 drivers/gpu/drm/bridge/tc358762.c                  |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c              |   4 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |   4 +-
 drivers/gpu/drm/i915/display/intel_vdsc.c          |   8 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          |   2 +-
 drivers/gpu/drm/i915/gt/intel_gt_pm.h              |  24 ++
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |  31 +-
 drivers/gpu/drm/i915/i915_pmu.c                    |  11 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 drivers/gpu/drm/imagination/pvr_hwrt.c             |   2 +
 drivers/gpu/drm/imagination/pvr_hwrt.h             |   2 +-
 drivers/gpu/drm/imagination/pvr_power.c            |   3 +-
 .../gpu/drm/imagination/pvr_rogue_fwif_client.h    |   2 +-
 drivers/gpu/drm/mediatek/mtk_crtc.c                |  12 +
 drivers/gpu/drm/mediatek/mtk_drm_drv.c             |   1 -
 drivers/gpu/drm/mediatek/mtk_dsi.c                 |   6 +-
 drivers/gpu/drm/mediatek/mtk_hdmi.c                |   9 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |   4 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   4 +-
 drivers/gpu/drm/msm/msm_gpu.h                      |  24 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |   3 +-
 drivers/gpu/drm/msm/msm_submitqueue.c              |   2 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml  |   1 +
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   4 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c    |  10 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c   |   3 +-
 drivers/gpu/drm/stm/Kconfig                        |   1 +
 drivers/gpu/drm/ttm/ttm_bo_util.c                  |  20 +
 drivers/gpu/drm/v3d/v3d_drv.h                      |   6 +
 drivers/gpu/drm/v3d/v3d_gem.c                      |   3 +-
 drivers/gpu/drm/v3d/v3d_sched.c                    |   9 +-
 drivers/gpu/drm/vc4/vc4_dsi.c                      |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |   6 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c               |  17 +-
 drivers/gpu/drm/xe/xe_gt_pagefault.c               |   5 +
 drivers/gpu/drm/xe/xe_guc_hwconfig.c               |  19 +
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  16 +-
 drivers/gpu/drm/xe/xe_oa.c                         |  16 +
 drivers/hwmon/Kconfig                              |   4 +-
 drivers/hwmon/aquacomputer_d5next.c                |   5 +-
 drivers/hwmon/da9052-hwmon.c                       |  44 ++-
 drivers/hwmon/emc2305.c                            |   2 +
 drivers/hwmon/it87.c                               |  55 ++-
 drivers/hwmon/pmbus/Kconfig                        |   5 +-
 drivers/hwmon/pmbus/ltc4286.c                      |   1 +
 drivers/hwmon/pmbus/xdp710.c                       |   1 +
 drivers/hwmon/tmp513.c                             |   9 +-
 drivers/hwmon/vexpress-hwmon.c                     |   4 +-
 drivers/i2c/busses/i2c-octeon-core.c               |   4 +-
 drivers/i2c/busses/i2c-qcom-geni.c                 |   2 +
 drivers/i2c/busses/i2c-sh_mobile.c                 |   5 +-
 drivers/iio/adc/mcp3564.c                          |   3 +
 .../iio/common/cros_ec_sensors/cros_ec_sensors.c   |   5 +-
 drivers/iio/dac/ad5758.c                           |   4 +-
 drivers/iio/light/hid-sensor-als.c                 |  16 +-
 drivers/infiniband/core/nldev.c                    |   5 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.c           |   4 +-
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c         |  73 +++-
 drivers/infiniband/hw/irdma/verbs.c                |   3 +
 drivers/infiniband/hw/mlx4/mr.c                    |   3 +
 drivers/infiniband/hw/mlx5/fs.c                    |  37 +-
 drivers/infiniband/hw/mthca/mthca_memfree.c        |   2 +-
 drivers/infiniband/hw/usnic/usnic_ib_qp_grp.c      |  13 +-
 drivers/input/keyboard/applespi.c                  |   1 +
 drivers/input/keyboard/atkbd.c                     |  24 ++
 drivers/input/keyboard/matrix_keypad.c             |  10 +-
 drivers/input/keyboard/mt6779-keypad.c             |   8 +-
 drivers/input/keyboard/pinephone-keyboard.c        |  30 +-
 drivers/input/misc/axp20x-pek.c                    |   6 +
 drivers/input/misc/xen-kbdfront.c                  |  23 +-
 drivers/input/mouse/cyapa_gen5.c                   |  33 +-
 drivers/input/rmi4/rmi_driver.c                    |   2 +-
 drivers/input/touchscreen/raydium_i2c_ts.c         |  18 +-
 drivers/input/touchscreen/sx8654.c                 |   7 +-
 drivers/input/touchscreen/wacom_w8001.c            |   2 +-
 drivers/md/dm-raid.c                               |   6 +
 drivers/md/md.c                                    |  31 +-
 drivers/md/md.h                                    |   3 +-
 drivers/md/raid5.c                                 |  14 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |  89 ++++-
 drivers/media/pci/intel/ipu6/ipu6-dma.c            |  44 ++-
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c      |   2 +
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c     |   6 +-
 drivers/media/pci/intel/ipu6/ipu6-mmu.c            |   2 +
 drivers/media/pci/intel/ipu6/ipu6-mmu.h            |   2 +
 drivers/media/pci/intel/ivsc/mei_csi.c             |  15 +-
 drivers/memory/atmel-ebi.c                         |  27 +-
 drivers/memory/fsl_ifc.c                           |  75 ++--
 drivers/memstick/core/memstick.c                   |   2 +-
 drivers/memstick/core/ms_block.c                   |  13 +-
 drivers/memstick/core/mspro_block.c                |   9 +-
 drivers/memstick/host/rtsx_usb_ms.c                |   2 +-
 drivers/misc/fastrpc.c                             |  19 +-
 drivers/mmc/core/block.c                           |   1 +
 drivers/mmc/core/card.h                            |   1 +
 drivers/mmc/core/core.c                            |  19 +-
 drivers/mmc/core/quirks.h                          |   9 +
 drivers/mmc/core/sd.c                              |   4 +-
 drivers/mmc/core/sdio_bus.c                        |  24 +-
 drivers/mmc/host/dw_mmc.c                          |   5 +
 drivers/mmc/host/mmci.c                            |   5 +-
 drivers/mmc/host/mmci_stm32_sdmmc.c                |  28 +-
 drivers/mmc/host/sh_mmcif.c                        |  23 +-
 drivers/mmc/host/sunxi-mmc.c                       |   6 +-
 drivers/mtd/chips/cfi_cmdset_0002.c                |  13 +-
 drivers/mtd/nand/spi/core.c                        |   2 +
 drivers/net/amt.c                                  |  46 ++-
 drivers/net/bonding/bond_main.c                    |   9 +-
 drivers/net/can/flexcan/flexcan-core.c             |  12 +-
 drivers/net/can/spi/mcp251x.c                      |  36 +-
 drivers/net/can/usb/gs_usb.c                       |   2 +-
 drivers/net/ethernet/amazon/ena/ena_com.c          |   2 +-
 drivers/net/ethernet/amazon/ena/ena_netdev.c       |   1 -
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  80 ++--
 drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c     |  47 ++-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c   |   3 +
 drivers/net/ethernet/freescale/fec_main.c          |  21 +-
 drivers/net/ethernet/google/gve/gve_main.c         |  22 +-
 drivers/net/ethernet/huawei/hinic/hinic_main.c     |   5 +-
 drivers/net/ethernet/huawei/hinic/hinic_port.c     |  28 +-
 drivers/net/ethernet/intel/ice/ice_lag.c           |   5 +-
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c        |  62 ++-
 drivers/net/ethernet/intel/ice/ice_sriov.c         |  13 +
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |   8 +-
 .../mellanox/mlx5/core/diag/fs_tracepoint.h        |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en.h       |  23 +-
 .../ethernet/mellanox/mlx5/core/en/reporter_tx.c   |   1 +
 .../net/ethernet/mellanox/mlx5/core/en/xsk/rx.c    |   3 +
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   |  16 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.h   |   4 +-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c         |  56 +--
 .../mellanox/mlx5/core/en_accel/ipsec_offload.c    |   2 +-
 .../ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c |  18 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |  17 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c   |  21 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |  11 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c    |   8 +-
 .../mellanox/mlx5/core/esw/acl/egress_lgcy.c       |   2 +-
 .../mellanox/mlx5/core/esw/acl/ingress_lgcy.c      |   2 +-
 .../net/ethernet/mellanox/mlx5/core/esw/bridge.c   |  20 +-
 .../net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c |   8 +-
 .../ethernet/mellanox/mlx5/core/eswitch_offloads.c |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/fs_cmd.c   |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c  |   1 +
 .../net/ethernet/mellanox/mlx5/core/fs_counters.c  | 437 ++++++++++-----------
 drivers/net/ethernet/mellanox/mlx5/core/health.c   |  12 +
 .../net/ethernet/mellanox/mlx5/core/lib/devcom.c   |  14 +
 .../net/ethernet/mellanox/mlx5/core/lib/devcom.h   |   2 +
 .../ethernet/mellanox/mlx5/core/lib/macsec_fs.c    |   8 +-
 .../net/ethernet/mellanox/mlx5/core/lib/vxlan.c    |  24 +-
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |   1 +
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c     |   3 +
 .../ethernet/mellanox/mlx5/core/steering/fs_dr.c   |   2 +-
 .../net/ethernet/microchip/sparx5/sparx5_fdma.c    |  12 +-
 .../ethernet/microchip/sparx5/sparx5_mactable.c    |   6 +-
 drivers/net/ethernet/pensando/ionic/ionic_dev.h    |   3 +-
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    |   7 +
 drivers/net/ethernet/pensando/ionic/ionic_lif.c    |  10 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   1 -
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  32 +-
 drivers/net/gtp.c                                  |   2 +
 drivers/net/ipvlan/ipvlan_main.c                   |  12 +-
 drivers/net/phy/bcm-phy-ptp.c                      |  19 +-
 drivers/net/tap.c                                  |   2 +
 drivers/net/team/team_core.c                       |   8 +
 drivers/net/tun.c                                  |   4 +-
 drivers/net/veth.c                                 |   9 +-
 drivers/net/virtio_net.c                           |   3 +-
 drivers/net/wireless/ath/ath10k/wmi.c              |   2 +-
 drivers/net/wireless/ath/ath9k/ath9k.h             |   3 -
 drivers/net/wireless/ath/ath9k/beacon.c            |  10 +-
 drivers/net/wireless/ath/ath9k/htc.h               |   2 -
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |  10 +-
 .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c  |   3 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |   2 +-
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c        |   2 -
 drivers/nvdimm/namespace_devs.c                    |  11 +-
 drivers/nvme/host/core.c                           |  41 +-
 drivers/nvme/host/fc.c                             |  26 +-
 drivers/nvme/host/nvme.h                           |   5 +-
 drivers/nvme/host/pci.c                            |  15 +-
 drivers/nvme/host/pr.c                             |   6 +-
 drivers/nvme/host/tcp.c                            |   5 +-
 drivers/nvme/host/trace.c                          |   2 +-
 drivers/nvme/target/admin-cmd.c                    |   1 +
 drivers/nvme/target/auth.c                         |  67 ++--
 drivers/nvme/target/configfs.c                     |  11 +-
 drivers/nvme/target/fc.c                           |  28 +-
 drivers/nvme/target/zns.c                          |  34 +-
 drivers/nvmem/core.c                               |   4 +-
 drivers/nvmem/imx-ocotp-scu.c                      |   7 +
 drivers/nvmem/layouts/onie-tlv.c                   |   9 +-
 drivers/nvmem/sprd-efuse.c                         |  17 +-
 drivers/parisc/eisa.c                              |   2 +-
 drivers/pci/probe.c                                |  26 +-
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c          |   5 +-
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c     |   5 +-
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c       |   4 +-
 drivers/pinctrl/mediatek/pinctrl-mtk-common-v2.c   |   4 +-
 drivers/pinctrl/pinctrl-ocelot.c                   |   4 +-
 drivers/pinctrl/pinctrl-scmi.c                     |  53 ++-
 drivers/pinctrl/qcom/pinctrl-msm.c                 |  17 +-
 drivers/pinctrl/qcom/pinctrl-sc8180x.c             |   1 +
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c           |  11 +-
 drivers/pmdomain/core.c                            |   5 +-
 drivers/pmdomain/imx/gpc.c                         |  28 +-
 drivers/pmdomain/imx/imx8m-blk-ctrl.c              |   4 +-
 drivers/pmdomain/renesas/rcar-sysc.c               |   7 +-
 drivers/pmdomain/samsung/exynos-pm-domains.c       |   1 +
 drivers/regulator/axp20x-regulator.c               |  12 +-
 drivers/regulator/tps65132-regulator.c             |   4 +-
 drivers/s390/char/sclp.h                           |  22 +-
 drivers/s390/char/sclp_ocf.c                       |   4 +-
 drivers/s390/char/sclp_tty.c                       |  21 +-
 drivers/scsi/device_handler/scsi_dh_alua.c         |   9 +-
 drivers/scsi/libfc/fc_rport.c                      |   9 +-
 drivers/scsi/mpt3sas/mpt3sas_base.c                |  16 +-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c                 |  18 +-
 drivers/scsi/qla2xxx/qla_dbg.c                     |   2 +-
 drivers/scsi/qla2xxx/qla_fw.h                      |   5 +-
 drivers/scsi/qla2xxx/qla_os.c                      |  74 +++-
 drivers/scsi/scsi_lib.c                            |   7 +-
 drivers/slimbus/messaging.c                        |  10 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |  12 +
 drivers/soc/tegra/pmc.c                            |  21 +-
 drivers/spi/spi-omap2-mcspi.c                      |   7 +
 drivers/spi/spi-zynqmp-gqspi.c                     |   3 +-
 drivers/target/iscsi/iscsi_target.c                |  14 +-
 drivers/target/iscsi/iscsi_target_erl0.c           |  18 +-
 drivers/target/iscsi/iscsi_target_erl0.h           |   1 +
 drivers/target/iscsi/iscsi_target_login.c          |   1 +
 drivers/target/iscsi/iscsi_target_nego.c           |   4 +-
 drivers/target/target_core_user.c                  |   7 +-
 drivers/tee/optee/notif.c                          |   2 +-
 drivers/tee/tee_shm.c                              |   2 +-
 .../intel/int340x_thermal/int3400_thermal.c        |   3 +-
 drivers/thermal/intel/intel_hfi.c                  |  27 +-
 drivers/thunderbolt/xdomain.c                      |  12 +-
 drivers/tty/serial/rp2.c                           |   4 +-
 drivers/tty/tty_io.c                               |   2 +-
 drivers/ufs/core/ufshcd.c                          |   1 +
 drivers/ufs/host/ufs-sprd.c                        |   8 +
 drivers/ufs/host/ufshcd-pci.c                      |   4 +-
 drivers/usb/class/cdc-acm.c                        |  24 +-
 drivers/usb/core/hcd.c                             |  17 +-
 drivers/usb/core/quirks.c                          |  40 +-
 drivers/usb/dwc3/core.c                            |   1 +
 drivers/usb/dwc3/gadget.c                          |   2 -
 drivers/usb/dwc3/host.c                            |   4 +
 drivers/usb/gadget/configfs.c                      |   3 +-
 drivers/usb/gadget/function/f_ecm.c                |   8 -
 drivers/usb/gadget/function/f_fs.c                 |   2 +-
 drivers/usb/gadget/function/f_hid.c                |  34 +-
 drivers/usb/gadget/function/f_loopback.c           |   7 +-
 drivers/usb/gadget/function/f_midi2.c              |  57 ++-
 drivers/usb/gadget/function/f_ncm.c                |  38 +-
 drivers/usb/gadget/function/f_phonet.c             |   5 +-
 drivers/usb/gadget/function/f_printer.c            |  14 +-
 drivers/usb/gadget/function/f_tcm.c                |   4 +-
 drivers/usb/gadget/function/f_uac2.c               |   6 +-
 drivers/usb/gadget/function/u_audio.c              |  17 +-
 drivers/usb/gadget/function/uvc_configfs.c         |   3 +-
 drivers/usb/gadget/udc/core.c                      |  10 +-
 drivers/usb/gadget/udc/m66592-udc.c                |  10 +-
 drivers/usb/gadget/udc/pch_udc.c                   |   8 +-
 drivers/usb/gadget/udc/r8a66597-udc.c              |  12 +
 drivers/usb/gadget/udc/tegra-xudc.c                |   9 +-
 drivers/usb/host/pci-quirks.c                      |  22 +-
 drivers/usb/host/xhci-ring.c                       |   6 +-
 drivers/usb/host/xhci.c                            |  25 +-
 drivers/usb/mtu3/mtu3_core.c                       |   5 +-
 drivers/usb/mtu3/mtu3_dr.c                         |   2 +-
 drivers/usb/musb/musb_core.c                       |  31 +-
 drivers/usb/musb/musb_dsps.c                       |  11 +
 drivers/usb/phy/phy-gpio-vbus-usb.c                |   8 +
 drivers/usb/serial/f81232.c                        |   3 +
 drivers/usb/serial/mct_u232.c                      |   2 +-
 drivers/usb/storage/unusual_devs.h                 |  19 +
 drivers/usb/typec/ucsi/ucsi_acpi.c                 |  30 ++
 drivers/vdpa/mlx5/net/mlx5_vnet.c                  |   4 +-
 drivers/vfio/device_cdev.c                         |   5 +
 drivers/vfio/vfio_main.c                           |   7 -
 drivers/video/fbdev/core/fbmem.c                   |   5 +-
 drivers/video/fbdev/core/fbsysfs.c                 |  59 ++-
 drivers/watchdog/aspeed_wdt.c                      |   9 +-
 drivers/watchdog/da9063_wdt.c                      |  13 +-
 drivers/watchdog/dw_wdt.c                          |   1 +
 drivers/watchdog/imx2_wdt.c                        |  13 +-
 drivers/watchdog/sbsa_gwdt.c                       |   9 +-
 drivers/watchdog/watchdog_dev.c                    |   3 +
 fs/btrfs/reflink.c                                 |   8 +-
 fs/btrfs/volumes.c                                 |   1 +
 fs/btrfs/zoned.c                                   |  47 ++-
 fs/btrfs/zoned.h                                   |   3 +
 fs/dcache.c                                        |   4 +-
 fs/efivarfs/vars.c                                 |   2 +-
 fs/erofs/super.c                                   |   5 +-
 fs/ext4/dir.c                                      |   2 +-
 fs/ext4/ext4.h                                     |   2 +
 fs/ext4/extents.c                                  |  80 ++--
 fs/ext4/extents_status.c                           |  32 +-
 fs/ext4/fast_commit.c                              |  71 ++--
 fs/ext4/ialloc.c                                   |   7 +-
 fs/ext4/indirect.c                                 |   2 +-
 fs/ext4/inline.c                                   |  36 +-
 fs/ext4/inode.c                                    |  52 ++-
 fs/ext4/ioctl.c                                    |   6 +-
 fs/ext4/mballoc.c                                  |   2 +
 fs/ext4/migrate.c                                  |  40 +-
 fs/ext4/orphan.c                                   |   8 +-
 fs/ext4/page-io.c                                  |   2 +
 fs/ext4/super.c                                    |   9 +-
 fs/ext4/xattr.c                                    |   8 +
 fs/fhandle.c                                       |   9 +-
 fs/fuse/virtio_fs.c                                |  58 ++-
 fs/iomap/buffered-io.c                             |  39 +-
 fs/jbd2/checkpoint.c                               |  10 +-
 fs/jbd2/commit.c                                   |  13 +-
 fs/jbd2/journal.c                                  |  25 +-
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |  17 +-
 fs/nfs/super.c                                     |   2 +
 fs/ntfs3/file.c                                    |  27 +-
 fs/pnode.c                                         |  15 +-
 fs/smb/client/cifs_unicode.c                       |   6 +-
 fs/smb/client/cifsacl.c                            |   2 +-
 fs/smb/client/cifsglob.h                           |   3 +
 fs/smb/client/compress/lz77.c                      |   6 +-
 fs/smb/client/misc.c                               |  13 +-
 fs/smb/client/smb1ops.c                            |  14 +-
 fs/smb/client/smb2ops.c                            |  73 +++-
 fs/smb/client/smb2pdu.c                            |  25 +-
 fs/smb/common/smb2pdu.h                            |   4 +-
 fs/smb/server/misc.c                               |   3 +-
 fs/smb/server/smb2pdu.c                            |  19 +-
 fs/smb/server/smb2pdu.h                            |  12 -
 fs/smb/server/vfs.c                                |   5 +-
 fs/zonefs/super.c                                  |   6 +-
 include/asm-generic/tlb.h                          |  10 +-
 include/drm/ttm/ttm_bo.h                           |  15 +-
 include/linux/bio.h                                |   2 -
 include/linux/blk_types.h                          |   3 +-
 include/linux/bootconfig.h                         |  24 ++
 include/linux/bpf.h                                |   3 +
 include/linux/bpf_lsm.h                            |   4 +-
 include/linux/dma-fence.h                          |   6 +-
 include/linux/fs.h                                 |   1 +
 include/linux/migrate.h                            |   1 +
 include/linux/mlx5/driver.h                        |  33 +-
 include/linux/mlx5/fs.h                            |   4 +-
 include/linux/mlx5/mlx5_ifc.h                      |   4 +-
 include/linux/netdevice.h                          |  14 +
 include/linux/pci.h                                |   2 +
 include/linux/skbuff.h                             |  10 +-
 include/linux/skbuff_ref.h                         |  44 +++
 include/linux/swap.h                               |   2 +-
 include/linux/user_events.h                        |  18 +-
 include/media/videobuf2-core.h                     |   8 +-
 include/net/inet_connection_sock.h                 |   3 +-
 include/net/ip.h                                   |  12 +-
 include/net/ipv6.h                                 |   1 +
 include/net/netfilter/nf_conntrack_helper.h        |  15 +
 include/net/request_sock.h                         |   2 -
 include/net/tcp.h                                  |  13 +-
 include/net/xfrm.h                                 |  12 +
 include/sound/soc.h                                |   1 +
 include/target/iscsi/iscsi_target_core.h           |   3 +
 include/trace/stages/init.h                        |   4 +-
 include/uapi/linux/pci_regs.h                      |   5 +
 init/main.c                                        |  29 +-
 io_uring/kbuf.h                                    |  12 +
 io_uring/net.c                                     |   2 +-
 io_uring/rsrc.c                                    |  37 +-
 io_uring/rsrc.h                                    |   4 +
 io_uring/sqpoll.c                                  |   6 +
 ipc/msg.c                                          |  14 +-
 kernel/bpf/bpf_inode_storage.c                     |  40 +-
 kernel/bpf/bpf_lsm.c                               |   2 +
 kernel/bpf/core.c                                  |  27 +-
 kernel/bpf/helpers.c                               |   2 +
 kernel/bpf/trampoline.c                            |   2 +-
 kernel/bpf/verifier.c                              |  16 +-
 kernel/cgroup/cgroup.c                             |  31 +-
 kernel/cgroup/freezer.c                            |  13 +-
 kernel/events/core.c                               | 162 +++++---
 kernel/events/uprobes.c                            |  24 +-
 kernel/fork.c                                      |   8 +-
 kernel/sched/core.c                                |  28 +-
 kernel/sched/idle.c                                |   7 +
 kernel/sched/pelt.c                                |   4 +-
 kernel/sched/sched.h                               |  15 +
 kernel/trace/bpf_trace.c                           |   5 +
 kernel/trace/ftrace.c                              |  26 +-
 kernel/trace/ring_buffer.c                         |  82 +++-
 kernel/trace/trace.c                               |  16 +-
 kernel/trace/trace.h                               |   1 -
 kernel/trace/trace_events_filter.c                 |  55 +--
 kernel/trace/trace_events_user.c                   |   8 +-
 kernel/trace/trace_hwlat.c                         |  41 +-
 kernel/trace/trace_probe.c                         |  11 +-
 kernel/trace/trace_probe.h                         |   1 +
 kernel/trace/trace_probe_tmpl.h                    |  50 ++-
 kernel/trace/tracing_map.c                         |   8 +-
 kernel/workqueue.c                                 |  58 ++-
 lib/test_maple_tree.c                              | 197 ++++++++++
 lib/xarray.c                                       |   3 +-
 mm/damon/core.c                                    |   7 +-
 mm/filemap.c                                       |   8 +-
 mm/huge_memory.c                                   |  50 ++-
 mm/hugetlb.c                                       |  26 +-
 mm/internal.h                                      |   1 +
 mm/madvise.c                                       |  65 +--
 mm/memory.c                                        |   5 +-
 mm/migrate.c                                       | 146 ++++---
 mm/migrate_device.c                                |  27 ++
 mm/mmap.c                                          |   6 +
 mm/mmu_gather.c                                    |   2 +
 mm/vmscan.c                                        |  12 +-
 net/6lowpan/6lowpan_i.h                            |  13 +-
 net/6lowpan/core.c                                 |   2 +-
 net/batman-adv/send.c                              |   1 +
 net/bluetooth/6lowpan.c                            |  18 +-
 net/bluetooth/hci_conn.c                           |  15 +-
 net/bluetooth/hci_sync.c                           | 131 +++++-
 net/bluetooth/l2cap_core.c                         |  63 ++-
 net/bluetooth/l2cap_sock.c                         |   4 +-
 net/bluetooth/mgmt.c                               |  19 +-
 net/bluetooth/smp.c                                |  13 +-
 net/bridge/br_mdb.c                                |  29 +-
 net/bridge/br_private.h                            |   1 +
 net/bridge/br_vlan.c                               |  31 +-
 net/can/bcm.c                                      |  55 ++-
 net/can/isotp.c                                    |  53 ++-
 net/can/j1939/bus.c                                |  34 +-
 net/can/j1939/j1939-priv.h                         |   1 +
 net/can/j1939/transport.c                          |  14 +-
 net/core/dev.c                                     |  16 +-
 net/core/filter.c                                  |  22 +-
 net/core/flow_dissector.c                          |  10 +-
 net/core/neighbour.c                               |  17 +-
 net/core/request_sock.c                            |  24 --
 net/core/skbuff.c                                  | 271 +++++++++----
 net/core/skmsg.c                                   |  13 +-
 net/core/sock.c                                    |   7 +-
 net/core/sock_map.c                                |   9 +
 net/core/stream.c                                  |   6 +-
 net/dcb/dcbnl.c                                    |   7 +
 net/devlink/netlink.c                              |   5 +-
 net/ieee802154/core.c                              |   2 +
 net/ieee802154/nl802154.c                          |   2 +-
 net/ipv4/fib_trie.c                                |   3 +-
 net/ipv4/fou_core.c                                |   9 +
 net/ipv4/icmp.c                                    |  12 +
 net/ipv4/inet_connection_sock.c                    |  53 ++-
 net/ipv4/inet_hashtables.c                         |  10 +-
 net/ipv4/inet_timewait_sock.c                      |   5 +-
 net/ipv4/ip_gre.c                                  |   1 +
 net/ipv4/ip_output.c                               |   9 +
 net/ipv4/tcp.c                                     |   2 +-
 net/ipv4/tcp_bpf.c                                 |  94 ++++-
 net/ipv4/tcp_cong.c                                |   6 +
 net/ipv4/tcp_fastopen.c                            |   2 +-
 net/ipv4/tcp_input.c                               |   5 +-
 net/ipv4/tcp_ipv4.c                                |  36 +-
 net/ipv4/tcp_metrics.c                             |   2 +-
 net/ipv4/tcp_output.c                              |   2 +-
 net/ipv4/tcp_timer.c                               |   3 +-
 net/ipv4/udp.c                                     |   1 +
 net/ipv6/addrconf.c                                |   6 +-
 net/ipv6/exthdrs.c                                 |  49 ++-
 net/ipv6/exthdrs_core.c                            |  25 +-
 net/ipv6/icmp.c                                    |  23 ++
 net/ipv6/ioam6_iptunnel.c                          |  16 +-
 net/ipv6/ip6_gre.c                                 |   6 +-
 net/ipv6/ip6_output.c                              |  17 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c            |  28 +-
 net/ipv6/raw.c                                     |   5 +
 net/ipv6/seg6_local.c                              | 147 +++++--
 net/ipv6/tcp_ipv6.c                                |  37 +-
 net/ipv6/udp.c                                     |   6 +
 net/l2tp/l2tp_ip6.c                                |   5 +
 net/mac80211/driver-ops.c                          |   1 +
 net/mac80211/driver-ops.h                          |   2 +-
 net/mac80211/drop.h                                |   1 +
 net/mac80211/iface.c                               |  40 +-
 net/mac80211/parse.c                               |   9 +-
 net/mac80211/rx.c                                  |   6 +
 net/mac80211/tdls.c                                |  21 +-
 net/mac80211/tx.c                                  |   7 +
 net/mac802154/iface.c                              |   5 +-
 net/mac802154/rx.c                                 |   4 +-
 net/mac802154/scan.c                               |  41 +-
 net/mptcp/mptcp_diag.c                             |  26 +-
 net/mptcp/options.c                                |   4 +
 net/mptcp/protocol.c                               |  53 ++-
 net/mptcp/protocol.h                               |  18 +-
 net/mptcp/subflow.c                                |   4 +-
 net/netfilter/ipvs/ip_vs_core.c                    |   3 +-
 net/netfilter/ipvs/ip_vs_proto_sctp.c              |   7 +
 net/netfilter/ipvs/ip_vs_proto_tcp.c               |   7 +
 net/netfilter/ipvs/ip_vs_proto_udp.c               |   6 +
 net/netfilter/ipvs/ip_vs_sync.c                    |   9 +-
 net/netfilter/nf_conntrack_expect.c                |  15 +-
 net/netfilter/nf_conntrack_netlink.c               |  36 +-
 net/netfilter/nf_nat_core.c                        |  46 ++-
 net/netfilter/nfnetlink_queue.c                    |   8 +
 net/netlink/af_netlink.c                           |  42 +-
 net/netlink/diag.c                                 |  18 +-
 net/packet/af_packet.c                             |  19 +-
 net/rds/af_rds.c                                   |   4 +-
 net/rds/tcp.h                                      |   1 +
 net/rds/tcp_recv.c                                 |  66 +++-
 net/sched/act_gate.c                               |  34 +-
 net/sctp/chunk.c                                   |   3 +-
 net/sctp/outqueue.c                                |   7 +-
 net/sctp/primitive.c                               |   3 +-
 net/sctp/sm_make_chunk.c                           |   8 +-
 net/sctp/sm_statefuns.c                            |   3 +-
 net/tipc/bcast.c                                   |   3 +-
 net/tipc/monitor.c                                 |  19 +-
 net/tipc/socket.c                                  |   5 +
 net/unix/garbage.c                                 |  17 +-
 net/vmw_vsock/vsock_bpf.c                          |   1 -
 net/wireless/core.c                                | 139 ++++---
 net/wireless/nl80211.c                             |   3 +
 net/wireless/scan.c                                |  14 +-
 net/wireless/util.c                                |   4 +-
 net/x25/af_x25.c                                   |   2 +-
 net/xdp/xsk.c                                      |   2 +
 net/xfrm/espintcp.c                                |   5 +-
 net/xfrm/xfrm_ipcomp.c                             |   2 +-
 net/xfrm/xfrm_policy.c                             |  24 +-
 net/xfrm/xfrm_state.c                              |  94 ++++-
 net/xfrm/xfrm_user.c                               |  45 ++-
 scripts/Makefile.extrawarn                         |   1 +
 security/bpf/hooks.c                               |   2 +-
 security/keys/encrypted-keys/encrypted.c           |   1 +
 security/keys/gc.c                                 |  13 +
 security/keys/internal.h                           |   2 +
 security/keys/key.c                                | 160 +++++---
 security/keys/keyctl.c                             |   5 +-
 security/keys/process_keys.c                       |  52 +--
 security/keys/trusted-keys/trusted_core.c          |   1 +
 security/safesetid/lsm.c                           |   8 +-
 security/selinux/avc.c                             |  20 +
 security/selinux/hooks.c                           |  99 +++--
 security/selinux/include/conditional.h             |   2 +
 security/selinux/selinuxfs.c                       |  23 ++
 security/selinux/ss/services.c                     |  29 +-
 sound/core/compress_offload.c                      |   4 +-
 sound/core/memalloc.c                              |   8 +-
 sound/core/oss/pcm_oss.c                           |   4 +
 sound/core/pcm_lib.c                               |   2 +
 sound/core/pcm_memory.c                            |   5 +
 sound/core/pcm_native.c                            |  18 +-
 sound/pci/hda/patch_realtek.c                      |   5 +-
 sound/soc/codecs/tas2781-fmwlib.c                  |   4 +-
 sound/soc/codecs/wcd934x.c                         |   6 +
 sound/soc/fsl/fsl_asrc.c                           |   5 +-
 sound/soc/fsl/fsl_easrc.c                          |   5 +-
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c        |  30 +-
 sound/soc/meson/aiu-fifo-i2s.c                     |  15 +-
 sound/soc/meson/aiu-fifo-spdif.c                   |  14 +-
 sound/soc/meson/aiu-fifo.c                         |   3 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |   8 +-
 sound/soc/soc-card.c                               |  14 +-
 sound/soc/soc-component.c                          |  36 +-
 sound/soc/soc-dai.c                                |  18 +-
 sound/soc/soc-link.c                               |  18 +-
 sound/soc/soc-pcm.c                                |  18 +-
 sound/soc/soc-utils.c                              |  26 ++
 sound/usb/mixer.c                                  |  20 +-
 sound/usb/mixer_quirks.c                           |   2 +-
 sound/usb/mixer_scarlett.c                         |  16 +-
 sound/usb/usx2y/usbusx2yaudio.c                    |   4 +-
 tools/bootconfig/Makefile                          |   1 +
 tools/bootconfig/main.c                            |  21 +-
 tools/bootconfig/test-bootconfig.sh                |  48 ++-
 tools/gpio/gpio-watch.c                            |   2 +-
 tools/perf/arch/x86/util/intel-bts.c               |   1 +
 tools/perf/arch/x86/util/intel-pt.c                |   1 +
 tools/perf/builtin-record.c                        |   2 +-
 .../arch/arm64/ampere/ampereonex/memory.json       |   5 +-
 tools/perf/pmu-events/jevents.py                   |   2 +-
 tools/perf/util/hist.c                             |   2 +-
 tools/perf/util/mmap.c                             |   4 +-
 tools/testing/selftests/lib.mk                     |   6 +-
 tools/testing/selftests/powerpc/Makefile           |   3 +-
 tools/testing/selftests/powerpc/pmu/Makefile       |   3 +-
 672 files changed, 7934 insertions(+), 3348 deletions(-)


