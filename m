Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379061;
	b=wIhIo+dylC5C5TKXS9bYp/D5gozLlUXYT0+VWgO36P0BEPBhT/uG9/9zgIjU952Eu8lS
	 CZ3esDnTUNdn+hNfuJjzbdHKKT+qfnzJYdLN0mLEM4Pr5raDI1hUQTFNQGbvapT2wHDGX
	 XEcsN1/Al6egbAM8GoLc6CdUAUYiWmS+FQ+7EfCbys2T+oLSJuEcZOMmyn8ftp+cBhmBx
	 72N+VnNcvNw71ll7zQy3BOoon2IMbpg8VDyS3HQ+5pwRGlLVae7jTegkdTK3FcJxmqO6Z
	 kTalIalDF27jdoR6IIgKOz+0KBf4631FaUhL5dI0kety86ACtpcu2eCFUrVHxN3XaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:User-Agent:X-stable:X-Patchwork-Hint:X-KernelTest-Patch:
	 X-KernelTest-Tree:X-KernelTest-Branch:X-KernelTest-Patches:
	 X-KernelTest-Version:X-KernelTest-Deadline:Content-Type:
	 Content-Transfer-Encoding;
	bh=+SD2mYNfbaHH9ebboJZRcb26tkG8U50nJqHRp5k+B78=;
	b=RmHzd1xspTxdBfckYjyTAQrJ2m4GkyxWBr3J5HX5YvLyiY+/X/NvoOFEuqMjBpG67sOP
	 soT4PZ55uR+xz5jockHrg+Fro4pbJx1Xmu0UCWO+mSIi2I8wZlok/unXRWpCr3vtNINdL
	 hRK/pr68K0M5yiJRrWvIz0BCJQJ6tdn/Edj+VY3hFgb6NqKTM8BPFxMel3Xo/GEQPCZJ8
	 chk+0saY2jcbdjL6FZ0xYNRBMgZ9FXeGoDqRcnf49bqN4sO2k38Sme3zZzn41Gl3FrOUF
	 5KHoNpnzKsMSjszX+oqH9h8BVGFb7aBoboPeJKhi1xNXznB4+Rv5nGWTFGBmVXMF+Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2PQIWqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C23606A32D;
	Fri,  4 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2PQIWqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1550D1F0092C;
	Fri,  4 Dec 2026 10:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379061;
	bh=+SD2mYNfbaHH9ebboJZRcb26tkG8U50nJqHRp5k+B78=;
	h=From:To:Cc:Subject:Date;
	b=W2PQIWqEuKNo6FfAqWhAZqE+uvWisGiypsq5quRTJ/OSsNBEoNtB9Zf8FSmfO3P5N
	 2FUpMA9H17lH8ZDUo4CjKT03IWnYmTTopo2zuwYhR2swu14wHi3HENfWsQXEQRkH7g
	 Urn2Ndmcf4i29UZrCFk2kFosd+/dpoXyzeNpAhOM=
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
Subject: [PATCH 7.3 000/742] 7.3.8-rc1 review
Date: Fri,  4 Dec 2026 18:57:44 +0900
Message-ID: <20261204100635.034361255@linuxfoundation.org>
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
X-KernelTest-Patch: http://kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
X-KernelTest-Tree: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
X-KernelTest-Branch: linux-7.3.y
X-KernelTest-Patches: git://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
X-KernelTest-Version: 7.3.8-rc1
X-KernelTest-Deadline: 2026-12-06T10:06+00:00
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the start of the stable review cycle for the 7.3.8 release.
There are 742 patches in this series, all will be posted as a response
to this one.  If anyone has any issues with these being applied, please
let me know.

Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
Anything received after that time might be too late.

The whole patch series can be found in one patch at:
	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
or in the git tree and branch at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
and the diffstat can be found below.

thanks,

greg k-h

-------------
Pseudo-Shortlog of commits:

Greg Kroah-Hartman <gregkh@linuxfoundation.org>
    Linux 7.3.8-rc1

Mani Tofigh <mt4022@columbia.edu>
    mm/shmem: don't drop a folio whose swap write failed

Ruben Wauters <ruben.wauters@linux.dev>
    drm/gud: fix potential divide error due to optimisation

Umang Pokhriyal <umangpokhriyall@gmail.com>
    userfaultfd: validate the whole range before changing write protection

Muchun Song <muchun.song@linux.dev>
    riscv/mm: fix hotplug page-table destructor handling

Jisheng Zhang <jszhang@kernel.org>
    riscv: convert pgtable_l4|l5_enabled to inline function

Zihan Xi <zihanx@nebusec.ai>
    ipvs: avoid stack overflow from recursive connection expiration

Julian Anastasov <ja@ssi.bg>
    ipvs: fix problems during connection deletion

Günther Noack <gnoack3000@gmail.com>
    landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER

Mickaël Salaün <mic@digikod.net>
    landlock: Wrap per-layer access masks in struct layer_config

Aleksandr Loktionov <aleksandr.loktionov@intel.com>
    i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam

Filip Balluch <fballuch@redhat.com>
    i40e: fix freeing of TX rings on RX allocation failure

Guenter Roeck <linux@roeck-us.net>
    hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126

Chen, Junjia <junjia.chen@intel.com>
    drm/xe: Unwrap sync fences before adding them as job dependencies

Petr Pavlu <petr.pavlu@suse.com>
    drm/xe: Include error-injection.h for ALLOW_ERROR_INJECTION()

Maíra Canal <mcanal@igalia.com>
    drm/vc4: Rebuild the V3D interrupt mask on every power transition

Jing Zhou <Jing.Zhou@amd.com>
    drm/amd/display: Seed boot clocks to avoid lowering pre-OS display clocks

Hengyu Liang <hengyul@cs.unc.edu>
    fuse: preserve ENOTCONN after failed initialization and disconnect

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

Donggeun Yoo <donggeunyoo.kernel@gmail.com>
    userfaultfd: clear the inherited uffd bit in move_swap_pte()

Shuai Liu <847807867@qq.com>
    xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Zhao Gongyi <zhaogongyi@bytedance.com>
    ext4: fix OOB memmove in ext4_xattr_set_entry

Guicai Ma <maguicai@kylinos.cn>
    KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: Update static calls before init

Jarkko Sakkinen <jarkko@kernel.org>
    KEYS: trusted: TEE: Synchronize session lifetime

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

Hengyu Liang <hengyul@cs.unc.edu>
    ALSA: pcm: oss: Refine slave hw_params after setting format

Rongen Wang <security@nitrohex.com>
    ALSA: timer: Protect the slave instance flags with the timer lock

Takashi Iwai <tiwai@suse.de>
    ALSA: usb-audio: Don't queue playback URBs after stop

Takashi Iwai <tiwai@suse.de>
    ALSA: oss: Fix deadlock at unregistering (again)

Suyuan Wang <stevewong@hust.edu.cn>
    ALSA: fireworks: Abort the transaction on a bus reset

Takashi Iwai <tiwai@suse.de>
    ALSA: hda/realtek: Fix regression on another Lenovo Legion 16IRX9H model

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

Po-Hao Huang <phhuang@realtek.com>
    wifi: rtw89: modify active scan rule for 6GHz band

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Flush exception route while replacing nexthop.

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.

Zhan Xusheng <zhanxusheng1024@gmail.com>
    vdso/math64: Use OPTIMIZER_HIDE_VAR() in __iter_div_u64_rem()

Kyle Zeng <kylebot@openai.com>
    tracing: Validate user addresses in faultable buffer copies

Vincent Donnefort <vdonnefort@google.com>
    tracing: Take trace_access_lock() in tracing_buffers_ioctl()

David Carlier <devnexen@gmail.com>
    tracing: Ignore .function on the function trace event

Baek Kyu, Kim <pocj8ur4in@gmail.com>
    tracing: Free tracer resources on instance creation failure

David Carlier <devnexen@gmail.com>
    tracing: Drop the synthetic event ref when clearing hist triggers

Steven Rostedt <rostedt@goodmis.org>
    tracing: Do not allow user events to add a system name

Jaewon Jung <jaewon8868@gmail.com>
    tracing: Avoid undefined shifts for zero histogram map size

Steven Rostedt <rostedt@goodmis.org>
    tracing: Add notrace to event functions that hook to ftrace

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

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry on unmount from persistent handle reopen

Siddharth Chintamaneni <sidchintamaneni@gmail.com>
    smb: client: fix busy dentry and inode on unmount from late oplock break

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: fail SMB2 responses with a bad signature

Suyuan Wang <stevewong@hust.edu.cn>
    smb: client: don't use read data that failed signature verification

ozgun kultekin <ozgunkultekin@gmail.com>
    smb: client: do not let the server grow a write subrequest

Fredric Cover <fredric.cover.lkernel@gmail.com>
    smb: client: convert path_consumed to mount charset units

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: sysfs: Propagate runtime PM resume errors

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: hwmon, debugfs: Propagate runtime PM resume errors

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: core: Restore jiffies conversion of device management timeouts

Stanley Jhu <stanleyjhu@google.com>
    scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resume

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

Guixin Liu <kanie@linux.alibaba.com>
    nvmet: use GFP_KERNEL for PR allocations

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
    net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets

Christian Schmidbauer <opensource@grische.xyz>
    net: stmmac: dwmac1000: don't discard frames with only a checksum error

Arun Iyengar <aiyengar1990@gmail.com>
    net: stmmac: drop the rest of the frame when napi_build_skb() fails

Chris J Arges <carges@cloudflare.com>
    net: prevent receive header offset overflow during decapsulation

Mateusz Jończyk <mat.jonczyk@o2.pl>
    net: phy: realtek: fix listing of sysfs directory tree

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

Ard Biesheuvel <ardb@kernel.org>
    xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code

Krystian Kaniewski <krystianmkaniewski@gmail.com>
    xarray: fix index jumping backwards in xas_find()

Tony Luck <tony.luck@intel.com>
    x86/resctrl: Add SNC support for Granite Rapids "D" CPU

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

Mike Rapoport (Microsoft) <rppt@kernel.org>
    userfaultfd: clear uffd state in child PTEs if uffd is released during fork

Eric Dumazet <edumazet@kernel.org>
    udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()

Shao Mingyin <shao.mingyin@zte.com.cn>
    ublk: dispatch the next fetch after a batch failure

Sankara Tankala <sankara.narayana@intel.com>
    thermal: int340x: processor_thermal: Fix Nova Lake-S PCI device ID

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

Marek Szyprowski <m.szyprowski@samsung.com>
    riscv: mm: reserve the DTB before scanning reserved memory

Yunhui Cui <cuiyunhui@bytedance.com>
    riscv: Fix SR_SUM leakage across context switches

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Skip remote reader page swap when on tail

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Order remote page commit with data and timestamp

Amit Machhiwal <amachhiw@linux.ibm.com>
    ring-buffer: Do not check si_mem_available() before deferred init completes

Vincent Donnefort <vdonnefort@google.com>
    ring-buffer: Check remote reader page commit before meta entries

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

David Hildenbrand (Arm) <david@kernel.org>
    mm/mmu_gather: flush pending references early before the folio limit

David Hildenbrand (Arm) <david@kernel.org>
    mm/gup: limit pagecache folio refcount when grabbing references

David Hildenbrand (Arm) <david@kernel.org>
    mm: limit pagecache folio refcount when splicing into pipes

David Hildenbrand (Arm) <david@kernel.org>
    mm: limit pagecache folio refcount when mapping pages

Muchun Song <muchun.song@linux.dev>
    mm: fix missing page-table destructor in pagetable_free()

Mike Rapoport (Microsoft) <rppt@kernel.org>
    mm/vma: undo userfaultfd unmap preparation when unmapping fails

David Hildenbrand (Arm) <david@kernel.org>
    mm/userfaultfd: fix PTE table overruns in UFFDIO_MOVE

Mani Tofigh <mt4022@columbia.edu>
    mm/shmem: fix swapin livelock on a mismatched large swap cache folio

David Hildenbrand (Arm) <david@kernel.org>
    mm/rmap: fix PTE table overruns during batched unmap

David Hildenbrand (Arm) <david@kernel.org>
    mm/rmap: fix PTE table overruns during batched reference checks

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_KERNEL_FILE_PAGES on cross-node migration

Ridong Chen <chenridong@xiaomi.com>
    mm/migrate: move NR_FILE_THPS on cross-node migration

Andrew Morton <akpm@linux-foundation.org>
    mm/mempolicy: use one node set for interleave weights

David Hildenbrand (Arm) <david@kernel.org>
    mm/memory-failure: fix folio refcount leak and min_order_for_split() locking

David Hildenbrand (Arm) <david@kernel.org>
    mm/memfd: handle GUP pins more reliably when write-sealing

David Hildenbrand (Arm) <david@kernel.org>
    mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE

Kuniyuki Iwashima <kuniyu@google.com>
    mm/kasan: detect double-free involving kfree_rcu_sheaf()

Kuniyuki Iwashima <kuniyu@google.com>
    mm/kasan/kunit: add double-free tests involving kfree_rcu_sheaf()

Zi Yan <ziy@nvidia.com>
    mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()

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

Darong Lu <zzyy19904204639@163.com>
    ipvs: wait grace period before reusing destinations

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: validate cport in received sync records

Axel Mierczuk <axel.mierczuk@1password.com>
    ipvs: skip cport 0 connections in ip_vs_conn_out_get()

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
    maple_tree: update internal warning and bug_on code

Liam R. Howlett (Google) <liam@infradead.org>
    maple_tree: fix rcu reader NULL dereference after the tree is emptied

Joas Antonio dos Santos <joasantonio108@gmail.com>
    mac802154: llsec: reject secured frames with security level 0

Ard Biesheuvel <ardb@kernel.org>
    lib/crc: Don't include <linux/types.h> in NEON intrinsics code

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

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: shared: use atomic set_bit() for descriptor flags

David Thompson <davthompson@nvidia.com>
    gpio: mlxbf2: Disable interrupts around the chip lock in direction ops

Alexandre Becholey <alex@becholey.ch>
    gpio: ljca: Validate the pin index of interrupt events

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: cdev: don't overwrite the whole flags field when configuring lines

Junyoung Jang <graypanda.inzag@gmail.com>
    fuse: skip dcache instantiation for readdirplus names with embedded NUL

Leon Ming <leonming@meta.com>
    fuse: set dentry epoch before making the dentry visible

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

Suyuan Wang <stevewong@hust.edu.cn>
    fbdev: cobalt_lcdfb: Don't read info after framebuffer_release()

Miro Kropacek <miro.kropacek@gmail.com>
    fbdev: atafb: Restrict SuperVidel handling to the Falcon

Eric Biggers <ebiggers@kernel.org>
    fscrypt: Initialize ->ci_master_key before publication

Breno Leitao <leitao@debian.org>
    fgraph: Do not mark index 0 in every shadow stack frame

Vineet Gupta <vineet.gupta@linux.dev>
    fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Yao Yiqi <yaoyiqi3@huawei.com>
    fbcon: Avoid cancel_delayed_work_sync() in atomic context

Sang-Heon Jeon <ekffu200098@gmail.com>
    fault-inject: fix boot failure with fault injection boot parameters

Aristeu Rozanski <aris@redhat.com>
    EDAC/i5000: Fix slot number passed to determine_mtr()

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Serialize restricted DMA pool initialization

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE

Marek Szyprowski <m.szyprowski@samsung.com>
    dma: swiotlb: Properly tear down the default pool on exit

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-pool: release CMA pages on atomic_pool_expand() error path

Marek Szyprowski <m.szyprowski@samsung.com>
    dma-coherent: serialize reserved memory pool initialization

Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
    cpufreq: Skip inactive policies in cpufreq_driver_target()

Sumit Gupta <sumitg@nvidia.com>
    cpufreq: CPPC: Set CPPC Enable register in cpu_init()

Mickaël Salaün <mic@digikod.net>
    clang-format: Fix formatting of guard()

Mickaël Salaün <mic@digikod.net>
    capabilities: Check PR_SET_SECUREBITS with ns_capable()

Jiri Olsa <jolsa@kernel.org>
    bpf: Restrict uprobe ctx writes to the registers ptrace can set

Xu Rao <raoxu@uniontech.com>
    Bluetooth: MGMT: Fix runtime config status opcode

Joas Antonio dos Santos <joasantonio108@gmail.com>
    Bluetooth: hci_qca: clear qca_memdump when discarding dump packets

Stanley Jhu <stanleyjhu@google.com>
    block: Keep RPM_ACTIVE in blk_pre_runtime_resume() when already active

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
    ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Marc Herrero <marcht@proton.me>
    ASoC: qcom: audioreach: only disconnect the route a mixer control owns

Nicholas E. Andrade <sdnick484@gmail.com>
    ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

Ben Cressey <ben@cressey.dev>
    arm64: kexec: use a typed entry to fix kCFI oops

Ard Biesheuvel <ardb@kernel.org>
    arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h

Ryan Roberts <ryan.roberts@arm.com>
    arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

Ryan Roberts <ryan.roberts@arm.com>
    arm64: cpufeature: Remove Neoverse-V3/AE from the BBML3 allow list

Muchun Song <muchun.song@linux.dev>
    arm64/mm: fix destructor for unconstructed hotplug page tables

Vineet Gupta <vgupta@kernel.org>
    ARC: io: work around GCC PR127718 in __raw_write{w,l}()

Christian Loehle <christian.loehle@arm.com>
    ACPI: CPPC: Reject EPP registers narrower than 8 bits

Geoffrey D. Bennett <g@b4.vu>
    ALSA: usb-audio: Add always_set_rate quirk for Yamaha MODX M

Ye Weihua <yeweihua4@huawei.com>
    ALSA: pcm: oss: Restore params flag after failed reconfiguration

Takashi Iwai <tiwai@suse.de>
    ALSA: hda/realtek: Fix regression on Lenovo Legion 16IRX9H

Aldo Ariel Panzardo <qwe.aldo@gmail.com>
    drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate the framebuffer selected for cursor updates

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate GB-only cursor command limits

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate command body sizes before parsing

Zack Rusin <zack.rusin@broadcom.com>
    drm/vmwgfx: validate backup buffer size in command buffer processing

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
    drm/vc4: Look up the async page flip fence before committing the flip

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

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdkfd: don't check the HMM range when getting its pages failed

Perry Yuan <perry.yuan@amd.com>
    drm/amdkfd: check CRIU SVM priv data bounds before allocating

David Francis <David.Francis@amd.com>
    drm/amdkfd: Acquire cwsr buffer during CRIU resume

David Francis <David.Francis@amd.com>
    drm/amdkfd: Acquire buffers in CRIU queue restore (again)

Benjamin Cheng <benjamin.cheng@amd.com>
    drm/amdgpu: wait for tlb flush before freeing BO

Kanala Ramalingeswara Reddy <Kanala.RamalingeswaraReddy@amd.com>
    drm/amdgpu: use supported SMU clock messages on SMU 15.0.0

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: unwind module init on failure

Jesse Zhang <Jesse.Zhang@amd.com>
    drm/amdgpu: release the IMU firmware with the other GFX microcode

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/amdgpu: only unregister the ATPX handler if we registered it

David Rosca <david.rosca@amd.com>
    drm/amdgpu: Fix VCE buffer size check for DPB and input surface

Erhan Bilgili <erhan.bilgili@gmail.com>
    drm/amdgpu: Fix UserQ slot availability checks

Christian König <christian.koenig@amd.com>
    drm/amdgpu: fix TLB invalidation fence handling v4

Andrei Krautsou <an9949an@gmail.com>
    drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2

Lijo Lazar <lijo.lazar@amd.com>
    drm/amdgpu: Allow cancelling a requested NPS mode

Allen Pan <Allen.Pan@amd.com>
    drm/amd/display: Update DCN42B stutter latency to match DCN42

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Take every stream out of self-refresh before a modeset

Egor Perevoshchikov <rickbatra0z@gmail.com>
    drm/amd/display: Restore PSR-SU guard in power module

Wenjing Liu <wenjing.liu@amd.com>
    drm/amd/display: Read DRAM channel width from SMU init table

Davey Hughes <davidralphhughes@gmail.com>
    drm/amd/display: Keep FreeSync flip timing across plane resets

Austin Zheng <Austin.Zheng@amd.com>
    drm/amd/display: Flip dml2_core_utils_get_segment_horizontal_contiguous() Inputs

Jackie Liu <liuyun01@kylinos.cn>
    drm/amd/display: Fix logger leak on perf trace allocation failure

Paul Menzel <pmenzel@molgen.mpg.de>
    drm/amd/display: Don't warn about vendor infoframe for non-infoframe sinks

Adrian Betschart <adrian.betschart@cinemaone.ch>
    drm/amd/display: Apply the HDMI RGB range default only to HDMI signals

Hugo Sales <hugo@hsal.es>
    drm/amd/display: Add the AUX backlight minimum once on the custom curve

Abdulla Bubshait <darkstego@gmail.com>
    drm/amd/display: Abort DPMS ON when enabling the link fails

Ivan Lipski <ivan.lipski@amd.com>
    drm/amd/display: Fix __udivdi3 link error in DCN6 DML2

Timur Kristóf <timur.kristof@gmail.com>
    drm/amdgpu/vce1: Fix checking whether VCE1 is idle

Wang Jiang <jiangwang@kylinos.cn>
    drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F

Joshua Horne <hornejd@etsu.edu>
    drm/amd/pm: send smu8 sclk level indices, not the level mask

Igor Paunovic <royalnet026@gmail.com>
    accel/rocket: number the cores by devicetree position, not bind order

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/xe: Don't abort the shrinker walk on -EBUSY

Sanjay Yadav <sanjay.kumar.yadav@intel.com>
    drm/xe/query: Use ordered clock reads for engine cycles cpu_delta

Matthew Auld <matthew.auld@intel.com>
    drm/xe/madvise: use already clamped pat_index

Zongyao Bai <zongyao.bai@intel.com>
    drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled

Thomas Hellström <thomas.hellstrom@linux.intel.com>
    drm/xe/dma-buf: Validate BOs on export to charge the exporter

Thomas Zimmermann <tzimmermann@suse.de>
    drm/vblank: timer: Do not block within critical section

Markus Schneider-Pargmann (TI) <msp@baylibre.com>
    drm/tilcdc: Fix suspend/resume drvdata

Fei Yu <fei.yu@intel.com>
    drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays

Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
    drm/sched: Ensure stopped entity cannot be re-added to the run-queue

Jiaming Fan <fan.jiaming@hotmail.com>
    drm/radeon: only unregister the ATPX handler if we registered it

Andrey Misiurov <amisiurov@cloudlinux.com>
    drm/radeon: Bound GPIO I2C table entry count from VBIOS

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau: do not return early from a synchronous VM_BIND

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau/instmem: map only the part of BAR2 that is used

Joe Finzel <joe@sudmix.de>
    drm/nouveau/gsp: only handle GSP interrupts routed to the host

Dave Airlie <airlied@redhat.com>
    drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)

Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
    drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping

Shigeaki Asai <y-asai.0816@docomonet.jp>
    drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled

Imre Deak <imre.deak@intel.com>
    drm/i915/ptl+: Fix TypeC detection for eDP on port B

Imre Deak <imre.deak@intel.com>
    drm/i915/ptl+: Add TypeC HPD pin selection for port B

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Clear CFF state on flip flush

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/psr: Re-arm PSR after flush

Imre Deak <imre.deak@intel.com>
    drm/i915/pps: Reset PPS state after TypeC port init on resume

Imre Deak <imre.deak@intel.com>
    drm/i915/pps: Hold a TypeC link reference for PPS VDD

Imre Deak <imre.deak@intel.com>
    drm/i915/mtl+: Use PHY type to identify TypeC ports in PLL ID lookup

Hanson Wang <hanson.wang@ugreen.com>
    drm/i915/dsb: Realign GOSUB only for QW slots 6 and 7

Imre Deak <imre.deak@intel.com>
    drm/i915/dp_aux: Take the TypeC port lock after the PPS lock

Jouni Högander <jouni.hogander@intel.com>
    drm/i915/display: Flush the fbdev frontbuffer

Ville Syrjälä <ville.syrjala@linux.intel.com>
    drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization

YuanZhe Liu <25031212351@stu.xidian.edu.cn>
    drm/gud: avoid divide error in gud_stats_debugfs

Fernand Sieber <sieberf@amazon.com>
    sched/core: Rank DL server picks as deadline in the core-wide pick

Zizhi Wo <wozizhi@huawei.com>
    block: fix BLKSECDISCARD zero-length range causing page cache invalidation

Sasha Levin <sashal@kernel.org>
    selftests/ublk: use the configured kernel UAPI headers

Sasha Levin <sashal@kernel.org>
    selftests: ublk: fix the build and file offsets on 32-bit

Ming Lei <tom.leiming@gmail.com>
    selftests: ublk: add test for going live over canceled io commands

Ming Lei <tom.leiming@gmail.com>
    selftests: ublk: move the control command helpers into ctrl.c

Arun Iyengar <aiyengar1990@gmail.com>
    iommu/vsi: Unprepare the clocks when getting the IRQ fails

Arun Iyengar <aiyengar1990@gmail.com>
    iommu/vsi: Don't resume the IOMMU in its interrupt handler

Arun Iyengar <aiyengar1990@gmail.com>
    iommu/vsi: Don't leak a runtime PM reference in the TLB flush

Daniel Golle <daniel@makrotopia.org>
    iommu/vsi: keep the runtime PM callbacks without PM_SLEEP

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf, sockmap: Clear the redirect target after the stream parser runs

Sechang Lim <rhkrqnwk98@gmail.com>
    bpf: Reject kernel threads in bpf_task_work_schedule()

Alexei Starovoitov <ast@kernel.org>
    bpf: Emit nospec after calls and atomics that write to the stack

Alexei Starovoitov <ast@kernel.org>
    bpf: Treat NOT_INIT as a pointer in __is_pointer_value()

Alexei Starovoitov <ast@kernel.org>
    bpf: Undo insn aux changes of a failed speculative path

Ard Biesheuvel <ardb@kernel.org>
    efi/libstub: loongarch: Provide 64-bit integer shift helpers for 32-bit

Breno Leitao <leitao@debian.org>
    sched/topology: Don't claim sched_domain_shared twice on the same domain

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

Felipe Pereira Stival <v0idpwn@gmail.com>
    tls: don't hide a queued KeyUpdate from poll()

Linus Torvalds <torvalds@linux-foundation.org>
    net: dpaa2-eth: fix objtool warning and logic bug

Jiayuan Chen <jiayuan.chen@linux.dev>
    tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the type of R0 at the exit of a struct_ops program

Alexei Starovoitov <ast@kernel.org>
    libbpf: Fix struct_ops members 59-61 and optional struct_ops maps

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Alexei Starovoitov <ast@kernel.org>
    bpf, sockmap: Keep the parser and sk_data_ready in sync

Jakub Sitnicki <jakub@cloudflare.com>
    bpf, sockmap: Fix psock update-side data races on sk->sk_prot and progs

Alexei Starovoitov <ast@kernel.org>
    bpf: Keep the MAC header in bpf_skb_change_tail()

Alexei Starovoitov <ast@kernel.org>
    bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()

Alexei Starovoitov <ast@kernel.org>
    bpf: Clear family and port of a short address for cgroup sockaddr hooks

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix slices behind the end of an XDP packet

Alexei Starovoitov <ast@kernel.org>
    bpf: Fail loads from a network header that was not set

Alexei Starovoitov <ast@kernel.org>
    bpf: Clear the data that bpf_msg_push_data() adds

Alexei Starovoitov <ast@kernel.org>
    bpf, arm64: Restore the shadow call stack pointer after an exception

Alexei Starovoitov <ast@kernel.org>
    bpf, x86: Fix the range of BPF code that has a frame pointer

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for the dump of all storages of sockets

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to pass values of insn_array as memory

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON to read pinned maps with special fields

Alexei Starovoitov <ast@kernel.org>
    bpf: Zero bpf_list_head in copies of map values

Alexei Starovoitov <ast@kernel.org>
    bpf: Require CAP_PERFMON for dumps of xlated insns

Alexei Starovoitov <ast@kernel.org>
    bpf: Limit reads of variables of the kernel

Alexei Starovoitov <ast@kernel.org>
    bpf: Give syscall programs without CAP_PERFMON the base helpers only

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix reads past an enum in prints of BTF data

Alexei Starovoitov <ast@kernel.org>
    bpf: Flush TLB when a page of arena replaces the scratch page

Alexei Starovoitov <ast@kernel.org>
    bpf: Refuse mmap() of a part of an arena

Alexei Starovoitov <ast@kernel.org>
    bpf: Take bpf_lock with interrupts disabled

Alexei Starovoitov <ast@kernel.org>
    bpf: Refuse metadata maps of signed programs that can be mapped writable

Alexei Starovoitov <ast@kernel.org>
    bpf: Check the attach type when a cgroup link gets another program

Alexei Starovoitov <ast@kernel.org>
    bpf: Fix NULL dereference in XDP redirect from async callbacks

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not fill jited line info for a hidden subprog

Alexei Starovoitov <ast@kernel.org>
    bpf: Add the symbol of a prog before its id

Alexei Starovoitov <ast@kernel.org>
    bpf: Leave nothing behind in the frame of bpf_throw()

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not trust the neighbour of tp_btf/neigh_create

Alexei Starovoitov <ast@kernel.org>
    bpf: Keep the names in front of a number in delegate options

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

Alexei Starovoitov <ast@kernel.org>
    bpf: Do not allow bpf_d_path() by an id of another BTF

Kuniyuki Iwashima <kuniyu@google.com>
    tcp: Don't clear saddr before ->put_port().

Eric Dumazet <edumazet@kernel.org>
    ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()

Aristo Chen <aristo.chen@canonical.com>
    net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Leonard Lausen <leonard@lausen.nl>
    ipv6: Honor suppress_prefixlength in fib6_lookup()

Jan Schär <jan@jschaer.ch>
    gpiolib: fix inverted trace values in gpiod_get_array_value()

Alexei Starovoitov <ast@kernel.org>
    bpf: Save irq flags on the stack when freeing a list head or rb root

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

Keisuke Tsukuda <tkdkei@outlook.jp>
    KEYS: trusted: caam: propagate protected key option parsing errors

Marco Giunta <marco_giunta@outlook.it>
    ASoC: aw88166: fix backup restoring the RE value instead of saving it

Andrea Parri <parri.andrea@gmail.com>
    ftrace: Fix lost recursion records in ftrace_record_recursion()

Michał Grzelak <michal.grzelak@linux.intel.com>
    drm/ttm/tests: do not count pages after pool's teardown

Marek Vasut <marex@nabladev.com>
    ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay application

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

Waiman Long <longman@redhat.com>
    tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE cpumask consistent

Shihuang Liu <shlomojune6@gmail.com>
    net: sock_reuseport: Check program type on the migration path

Alexei Starovoitov <ast@kernel.org>
    bpf: Let the bpf_fastcall boundary cover the longest pattern

Amit Patole <amit.patole@gmail.com>
    jbd2: document the h_invalid handle flag

Christian Göttsche <cgzones@googlemail.com>
    jbd2: set JBD2_LOADED under j_state_lock

Ojaswin Mujoo <ojaswin@linux.ibm.com>
    ext4: Fix sparse warning in extents kunit test when EXT4_KUNIT_TESTS=m

Filipe Manana <fdmanana@suse.com>
    btrfs: fix delayed inode count leak after failure to delete inode ref

Filipe Manana <fdmanana@suse.com>
    btrfs: fix incorrect task accounting on error during io_uring read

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

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_m2m: allow only one task at a time per stream

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_easrc: fix context ownership on repeated hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Andy Shevchenko <andriy.shevchenko@linux.intel.com>
    ASoC: fsl_asrc: Replace dma_request_slave_channel() by dma_request_chan()

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params

Stefan Ghetu <stefan.ghetu@nxp.com>
    ASoC: fsl_asrc_m2m: fix out-of-bounds write when draining the output FIFO

Qu Wenruo <wqu@suse.com>
    btrfs: fix a race between reflink and compressed writes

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

Bart Van Assche <bvanassche@acm.org>
    srcu: Make the srcu_dereference_check() reader lock check conditional

Bart Van Assche <bvanassche@acm.org>
    bit_spinlock: Fix the __bitlock() macro definition

Ian Forbes <ian.forbes@broadcom.com>
    ttm/pool: Don't leak LRU list on shutdown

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

Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
    scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: skip disabled Tx rings when setting the queue NAPI

Dimitri Daskalakis <daskald@meta.com>
    eth: fbnic: wait on the correct queues in fbnic_queue_stop()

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
    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access()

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
    fbnic: Initialize and reset the HW stats before they can be read

Alexander Duyck <alexanderduyck@fb.com>
    fbnic: Cover all of the HW stats with the stats lock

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

Danish Khateeb <danishkhateeb03@gmail.com>
    HID: corsair: use disable_work_sync() to tear down the LED workers

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Use controller handles for periodic advertising

Cen Zhang <zzzccc427@gmail.com>
    Bluetooth: hci_sync: Fix remaining advertising instance UAFs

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
    s390/cert_store: Unlink before invalidate in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()

Heiko Carstens <hca@linux.ibm.com>
    s390/cert_store: Fix return code handling in invalidate_keyring_keys()

Jarkko Sakkinen <jarkko@kernel.org>
    s390/cert_store: Hold keyring->sem while reading the keyring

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

Long Wei <longwei27@huawei.com>
    kho: do not expose incoming sub-blob contents in debugfs

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
    Bluetooth: L2CAP: return LE credits from recvmsg under the conn lock

Changyul Lee <lcy8047@gmail.com>
    scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Kyle Mahlkuch <kmahlkuc@linux.ibm.com>
    scsi: lpfc: Fix race conditions in ELS retry handling

Toke Høiland-Jørgensen <toke@toke.dk>
    wifi: ath9k: make sure we stop the wmi tasklet on init fail

Miri Korenblit <miriam.rachel.korenblit@intel.com>
    wifi: iwlwifi: mvm: correctly check the API version

Michail Andreas Michalopoulos <mike.michalo@gmail.com>
    ksmbd: sign the last response of a compound that ends early

Geert Uytterhoeven <geert+renesas@glider.be>
    phy: PHY_GOOGLE_USB should depend on ARCH_GOOGLE

Shawn Lin <shawn.lin@rock-chips.com>
    phy: rockchip: naneng-combphy: Fix overwritten PLL SSC control bit

Michael Burch <me@michaelburch.net>
    Revert "phy: qcom: qmp-pcie: Skip PHY reset if already up"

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

Rob Clark <robin.clark@oss.qualcomm.com>
    drm/msm/gem: Fix VM_BIND range check

Tzung-Bi Shih <tzungbi@kernel.org>
    reset: Fix circular locking dependency in reset_controller_unregister()

Tzung-Bi Shih <tzungbi@kernel.org>
    reset: Fix reset_control leak when put after controller unregister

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

Connor Abbott <cwabbott0@gmail.com>
    drm/msm: Fix GMEM_BASE on a8xx

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Free mailbox state on mapping failure

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: Unregister notifier on enable failure

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: imx: Validate MISC control response size

Sudeep Holla <sudeep.holla@kernel.org>
    firmware: arm_scmi: imx: Track copied syslog words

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

Rob Herring (Arm) <robh@kernel.org>
    arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region size

Geert Uytterhoeven <geert+renesas@glider.be>
    firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale

Mario Limonciello <mario.limonciello@amd.com>
    tpm: Call cmd_ready/go_idle for each command transmission

Jeff Johnson <jeff.johnson@oss.qualcomm.com>
    Revert "wifi: ath10k: Stop unanswered temperature reads"

Mathias Nyman <mathias.nyman@linux.intel.com>
    xhci: keep port link_inactive and connected flags in sync when polled

Yiyu Zhou <yiyu@yiyuzhou.io>
    xhci: give back TDs and clean up ep0 after disconnect

Zain Aboobacker <zainaboobacker33@gmail.com>
    usb: xhci: fix typos in comments

Qu Wenruo <wqu@suse.com>
    btrfs: fix the fsverity callback where unexpected range is verified

Julian Anastasov <ja@ssi.bg>
    ipvs: honor the overload state and do not enter it forever

Julian Anastasov <ja@ssi.bg>
    ipvs: read flags and seqs in master atomically

Josef Bacik <josef@toxicpanda.com>
    w1: w1_therm: lock the list of slaves for the bulk read

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't replay handle reopens inside SMB2_open()

Paulo Alcantara <pc@manguebit.org>
    smb: client: let umount -f stop waiting for reconnects on hard mounts

Paulo Alcantara <pc@manguebit.org>
    smb: client: retry writeback after losing the connection, share or handle

Paulo Alcantara <pc@manguebit.org>
    smb: client: don't fail writeback preparation if the task is dying

Paulo Alcantara <pc@manguebit.org>
    smb: client: remove commented-out cancel_*_requests() calls

Takashi Iwai <tiwai@suse.de>
    Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"

Rafael J. Wysocki <rafael.j.wysocki@intel.com>
    ACPI: PM: Avoid initializing power management for absent devices

Theodore Ts'o <tytso@mit.edu>
    ext4: don't track metadata buffers on an inode during fast commit replay

Olga Kornievskaia <okorniev@redhat.com>
    NFSv4: wake blocking lock waiters when a delegated lock is released

Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
    gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()

Rosen Penev <rosenp@gmail.com>
    gpio: mvebu: name regmaps to fix debugfs collisions

Ian Bridges <icb@fastmail.org>
    ksmbd: skip metadata-only stream opens in the delete check

Ian Bridges <icb@fastmail.org>
    ksmbd: skip metadata-only opens in sharing checks

Ian Bridges <icb@fastmail.org>
    ksmbd: let the parent's DACL grant DELETE and FILE_READ_ATTRIBUTES

Tejun Heo <tj@kernel.org>
    sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Re-initialize RCD buffer with "V1.0" before every start

Stefan Haberland <sth@linux.ibm.com>
    s390/dasd: Fix typo 'immediatly' -> 'immediately'

Anton Lundin <glance@ac2.se>
    hwmon: (nct6775) Handle dual use registers

Tim Menninger <tmenninger@everpuredata.com>
    pNFS: avoid repeatedly cancelling I/O for the same lseg

Benjamin Coddington <ben.coddington@hammerspace.com>
    pNFS: allow layout drivers to cancel I/O to a single device

Benjamin Coddington <ben.coddington@hammerspace.com>
    NFSv4/flexfiles: report the intended opnum when DS connection setup fails

Christian Brauner <brauner@kernel.org>
    fs: set I_METADATA_WRITEBACK in mmb_mark_buffer_dirty()

Matthew Wilcox (Oracle) <willy@infradead.org>
    buffer: Document mmb_mark_buffer_dirty()

Debarghya Kundu <debarghyak@google.com>
    gve: Fix backward stats when interface goes down or configuration is adjusted

Masami Hiramatsu (Google) <mhiramat@kernel.org>
    kprobes: Switch ftrace ops when adding probe with post_handler

Kuniyuki Iwashima <kuniyu@google.com>
    ipv6: Remove IPV6_ADDRFORM.

Kang Chen <k.chen@smail.nju.edu.cn>
    sched_ext: make DSQ iterator stay drained after NULL

Rahad Bhuiya <rahadbhuiya2021@gmail.com>
    sched_ext: Reset task fields on exit of an SCX_TASK_READY task

Alice Ryhl <aliceryhl@google.com>
    rust_binder: push BR_TRANSACTION_COMPLETE before BR_FAILED_REPLY

Ian Abbott <abbotti@mev.co.uk>
    comedi: comedi_bond: Fix leak of opened device references

Wahid Khan <wahidzk0091@gmail.com>
    ksmbd: refuse to read a handle that is not open for reading

Jiwoo Kim <arpe1618@gmail.com>
    ksmbd: pin parent dentries in SMB2 CREATE ACL path

Zhao Li <enderaoelyther@gmail.com>
    Bluetooth: L2CAP: Only accept LE responses to outstanding requests

Pin-yen Lin <treapking@google.com>
    gve: Block invalid ring sizes when device options are 0

Pin-yen Lin <treapking@google.com>
    gve: Fix race between stats query and queue reconfig

Gregory Price (Meta) <gourry@gourry.net>
    mm/hugetlb: retry the pool walk when the zonelist is rebuilt

Gregory Price (Meta) <gourry@gourry.net>
    mm/page_alloc: retry allocations that raced with a zonelist rebuild

Qiqi Liu <liuqiqi@kylinos.cn>
    mm/page_alloc: apply per-task GFP context in bulk allocator

Peter Zijlstra <peterz@infradead.org>
    sched/fair: Make cfs_rq::idle the sum of ancestor tg::idle

Peter Zijlstra <peterz@infradead.org>
    sched/fair: Use guard in sched_group_set_idle()


-------------

Diffstat:

 .clang-format                                      |   1 -
 Documentation/admin-guide/mm/kho.rst               |   4 -
 Documentation/arch/arm64/silicon-errata.rst        |   6 +
 Documentation/bpf/signing.rst                      |   3 +-
 Documentation/networking/tls.rst                   |   7 +-
 Documentation/trace/boottime-trace.rst             |   8 +-
 Makefile                                           |   8 +-
 arch/arc/include/asm/io.h                          |  13 +-
 arch/arm/boot/dts/st/Makefile                      |   4 +-
 arch/arm64/boot/dts/arm/corstone1000-a320.dtsi     |   2 +-
 arch/arm64/boot/dts/st/stm32mp231.dtsi             |  16 +-
 arch/arm64/boot/dts/st/stm32mp233.dtsi             |   1 +
 arch/arm64/boot/dts/st/stm32mp251.dtsi             |  14 +
 arch/arm64/boot/dts/st/stm32mp253.dtsi             |   1 +
 arch/arm64/include/asm/kexec.h                     |   2 +
 arch/arm64/include/asm/neon-intrinsics.h           |  24 +-
 arch/arm64/kernel/cpufeature.c                     |   3 -
 arch/arm64/kernel/machine_kexec.c                  |   7 +-
 arch/arm64/kernel/probes/uprobes.c                 |   6 +
 arch/arm64/kernel/relocate_kernel.S                |  11 +-
 arch/arm64/kernel/vmlinux.lds.S                    |   5 +-
 arch/arm64/mm/mmu.c                                |   3 +-
 arch/arm64/net/bpf_jit_comp.c                      |   7 +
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
 arch/riscv/include/asm/pgtable-64.h                |  50 +-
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
 arch/riscv/mm/init.c                               | 105 ++-
 arch/riscv/mm/kasan_init.c                         |  20 +-
 arch/riscv/mm/pgtable.c                            |   4 +-
 arch/riscv/mm/ptdump.c                             |   4 +-
 arch/s390/appldata/appldata_base.c                 |  12 +-
 arch/s390/kernel/cert_store.c                      | 139 +--
 arch/x86/Kconfig                                   |   2 +-
 arch/x86/Makefile                                  |   1 +
 arch/x86/kernel/apic/msi.c                         |   2 +-
 arch/x86/kernel/cpu/mce/core.c                     |  18 +-
 arch/x86/kernel/cpu/resctrl/monitor.c              |   1 +
 arch/x86/kernel/uprobes.c                          |  15 +
 arch/x86/net/bpf_jit_comp.c                        |  11 +-
 arch/x86/platform/efi/efi.c                        |  34 +
 arch/x86/platform/efi/quirks.c                     |   4 -
 block/blk-iocost.c                                 |   3 +-
 block/blk-pm.c                                     |  13 +-
 block/ioctl.c                                      |  13 +-
 drivers/accel/rocket/rocket_core.h                 |   4 +
 drivers/accel/rocket/rocket_drv.c                  |  96 ++-
 drivers/accel/rocket/rocket_drv.h                  |  13 +-
 drivers/accel/rocket/rocket_gem.c                  |  33 +-
 drivers/accel/rocket/rocket_gem.h                  |   4 +-
 drivers/accel/rocket/rocket_job.c                  |   6 +-
 drivers/accel/rocket/rocket_job.h                  |   2 +-
 drivers/acpi/cppc_acpi.c                           |   9 +
 drivers/acpi/device_pm.c                           |  23 +-
 drivers/acpi/glue.c                                |   8 +-
 drivers/android/binder/error.rs                    |   1 -
 drivers/android/binder/thread.rs                   |  66 +-
 drivers/ata/libata-core.c                          |   3 +
 drivers/ata/libata-scsi.c                          |   2 +-
 drivers/block/ublk_drv.c                           |  25 +-
 drivers/bluetooth/btintel_pcie.c                   |  31 +-
 drivers/bluetooth/hci_qca.c                        |   1 +
 drivers/char/tpm/tpm-chip.c                        |  24 -
 drivers/char/tpm/tpm-interface.c                   |  22 +
 drivers/comedi/drivers/comedi_bond.c               |  24 +-
 drivers/cpufreq/cppc_cpufreq.c                     |  14 +-
 drivers/cpufreq/cpufreq.c                          |   8 +
 drivers/cpufreq/intel_pstate.c                     |  52 +-
 drivers/dma/idxd/cdev.c                            |   1 +
 drivers/dma/sh/rcar-dmac.c                         |   4 +-
 drivers/dma/stm32/stm32-mdma.c                     |   1 +
 drivers/edac/i5000_edac.c                          |   4 +-
 drivers/firmware/arm_ffa/driver.c                  |  11 +-
 drivers/firmware/arm_scmi/notify.c                 |   4 +-
 drivers/firmware/arm_scmi/transports/Kconfig       |   2 +-
 drivers/firmware/arm_scmi/transports/mailbox.c     |   7 +-
 .../firmware/arm_scmi/vendors/imx/imx-sm-misc.c    |  18 +-
 drivers/firmware/efi/libstub/Makefile              |   7 +-
 drivers/firmware/efi/libstub/tpm.c                 |   2 +-
 drivers/gpio/gpio-davinci.c                        |   4 +-
 drivers/gpio/gpio-ljca.c                           |  11 +-
 drivers/gpio/gpio-mlxbf2.c                         |  29 +-
 drivers/gpio/gpio-mvebu.c                          |  24 +-
 drivers/gpio/gpio-virtio.c                         |  13 +-
 drivers/gpio/gpiolib-cdev.c                        |  95 +-
 drivers/gpio/gpiolib-shared.c                      |   5 +-
 drivers/gpio/gpiolib.c                             |  51 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_atpx_handler.c   |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  14 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |  39 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |  52 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.h            |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c            |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c            |  33 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |  39 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |  22 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |   1 +
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |   7 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c              |  13 +
 drivers/gpu/drm/amd/amdgpu/soc21.c                 |   3 +
 drivers/gpu/drm/amd/amdgpu/vce_v1_0.c              |  25 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c           |  20 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   9 +-
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |  44 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |  17 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  74 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 137 ++-
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.c    |   9 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |  19 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.h    |   3 +-
 .../amdgpu_dm/tests/amdgpu_dm_backlight_test.c     |  14 +-
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     |  90 +-
 .../amd/display/dc/clk_mgr/dcn42/dcn42_clk_mgr.c   |   3 +
 .../amd/display/dc/clk_mgr/dcn42b/dcn42b_clk_mgr.c |   4 +
 .../gpu/drm/amd/display/dc/clk_mgr/dcn60/dalsmc.h  |   3 +-
 .../amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c   |   3 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |  18 +-
 .../dml21/inc/bounding_boxes/dcn42b_soc_bb.h       |   4 +-
 .../inc/bounding_boxes/utm_qos_model_dchub_v2.h    |  32 +-
 .../inc/bounding_boxes/utm_qos_model_dchub_v3.h    |   2 +-
 .../src/dml2_core/dml2_core_dcn5_calcs_dchub.c     |   8 +-
 drivers/gpu/drm/amd/display/dc/link/link_dpms.c    |   2 +-
 .../drm/amd/display/modules/freesync/freesync.c    |  12 +-
 .../gpu/drm/amd/display/modules/power/power_psr.c  |   9 +-
 .../drm/amd/include/asic_reg/vce/vce_1_0_sh_mask.h |   2 -
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    |  14 +-
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c     |   2 +-
 drivers/gpu/drm/drm_syncobj.c                      |  44 +-
 drivers/gpu/drm/drm_vblank.c                       |  34 +-
 drivers/gpu/drm/gud/gud_drv.c                      |  13 +-
 drivers/gpu/drm/i915/display/intel_cdclk.c         |  13 +-
 drivers/gpu/drm/i915/display/intel_ddi.c           |   6 +-
 drivers/gpu/drm/i915/display/intel_display.c       |  11 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c        |  39 +-
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c      |   3 +-
 drivers/gpu/drm/i915/display/intel_dsb.c           |  16 +-
 drivers/gpu/drm/i915/display/intel_fbdev.c         |  13 +-
 drivers/gpu/drm/i915/display/intel_pps.c           |  14 +
 drivers/gpu/drm/i915/display/intel_psr.c           |  41 +-
 drivers/gpu/drm/i915/display/intel_tc.c            |   9 +-
 drivers/gpu/drm/i915/i915_vma.c                    |   2 +-
 drivers/gpu/drm/i915/i915_vma_types.h              |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c          |   2 +-
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |   4 +-
 drivers/gpu/drm/msm/msm_drv.c                      |   3 +-
 drivers/gpu/drm/msm/msm_gem_submit.c               |   5 +-
 drivers/gpu/drm/msm/msm_gem_vma.c                  |  11 +-
 .../gpu/drm/nouveau/include/nvkm/engine/falcon.h   |   1 +
 drivers/gpu/drm/nouveau/nouveau_display.c          |  11 +-
 drivers/gpu/drm/nouveau/nouveau_sched.c            |   6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c    |   6 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga100.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/ga102.c    |   1 +
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c  |  32 +-
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c  |   4 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/tu102.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv50.c |  19 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/instmem/priv.h |   3 +
 drivers/gpu/drm/radeon/radeon_atombios.c           |  22 +-
 drivers/gpu/drm/radeon/radeon_atpx_handler.c       |  13 +-
 drivers/gpu/drm/scheduler/sched_rq.c               |   7 +
 drivers/gpu/drm/tilcdc/tilcdc_drv.c                |   6 +-
 drivers/gpu/drm/ttm/tests/ttm_pool_test.c          |   2 -
 drivers/gpu/drm/ttm/ttm_pool.c                     |   1 +
 drivers/gpu/drm/vc4/vc4_bo.c                       |  43 +-
 drivers/gpu/drm/vc4/vc4_crtc.c                     | 136 ++-
 drivers/gpu/drm/vc4/vc4_drv.h                      |  21 +-
 drivers/gpu/drm/vc4/vc4_gem.c                      |  20 +-
 drivers/gpu/drm/vc4/vc4_hvs.c                      |  18 +-
 drivers/gpu/drm/vc4/vc4_irq.c                      |  41 +-
 drivers/gpu/drm/vc4/vc4_v3d.c                      |   7 +-
 drivers/gpu/drm/vc4/vc4_validate.c                 |  15 +-
 drivers/gpu/drm/vc4/vc4_validate_shaders.c         |   7 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_bo.c                 |   3 +
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.c       | 166 ++--
 drivers/gpu/drm/vmwgfx/vmwgfx_cursor_plane.h       |   4 +
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c            | 208 +++++
 drivers/gpu/drm/vmwgfx/vmwgfx_gem.c                |  11 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_gmrid_manager.c      |  55 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c                |   6 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c                |  21 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c           |   1 +
 drivers/gpu/drm/vmwgfx/vmwgfx_shader.c             |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_streamoutput.c       |   2 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_surface.c            |  28 +-
 drivers/gpu/drm/vmwgfx/vmwgfx_validation.h         |  13 +-
 drivers/gpu/drm/xe/xe_device.c                     |  11 +-
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  82 +-
 drivers/gpu/drm/xe/xe_exec_queue.c                 |   1 +
 drivers/gpu/drm/xe/xe_ggtt.c                       |   2 +-
 drivers/gpu/drm/xe/xe_guc.c                        |   1 +
 drivers/gpu/drm/xe/xe_guc_ads.c                    |   2 +-
 drivers/gpu/drm/xe/xe_guc_ct.c                     |   2 +-
 drivers/gpu/drm/xe/xe_guc_log.c                    |   2 +-
 drivers/gpu/drm/xe/xe_guc_relay.c                  |   2 +-
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c              |  14 +-
 drivers/gpu/drm/xe/xe_hw_engine_class_sysfs.c      |   1 +
 drivers/gpu/drm/xe/xe_hw_engine_group.c            |   2 +
 drivers/gpu/drm/xe/xe_hwmon.c                      |  22 +-
 drivers/gpu/drm/xe/xe_hwmon.h                      |   2 +
 drivers/gpu/drm/xe/xe_mmio.c                       |   1 +
 drivers/gpu/drm/xe/xe_oa.c                         |   1 +
 drivers/gpu/drm/xe/xe_pm.c                         |   2 +-
 drivers/gpu/drm/xe/xe_pt.c                         |   2 +
 drivers/gpu/drm/xe/xe_pxp.c                        |   2 +
 drivers/gpu/drm/xe/xe_query.c                      |   6 +-
 drivers/gpu/drm/xe/xe_shrinker.c                   |   3 +
 drivers/gpu/drm/xe/xe_sriov.c                      |   2 +-
 drivers/gpu/drm/xe/xe_sync.c                       |  34 +-
 drivers/gpu/drm/xe/xe_tile.c                       |   2 +-
 drivers/gpu/drm/xe/xe_tuning.c                     |   2 +
 drivers/gpu/drm/xe/xe_uc_fw.c                      |   2 +-
 drivers/gpu/drm/xe/xe_vm.c                         |   1 +
 drivers/gpu/drm/xe/xe_vm_madvise.c                 |   5 +-
 drivers/gpu/drm/xe/xe_wa.c                         |   2 +-
 drivers/gpu/drm/xe/xe_wopcm.c                      |   2 +-
 drivers/hid/hid-corsair.c                          |   6 +-
 drivers/hid/hid-letsketch.c                        |  21 +-
 drivers/hid/hid-magicmouse.c                       |   2 +-
 drivers/hid/hid-nintendo.c                         |   2 +-
 drivers/hid/hid-sensor-custom.c                    | 125 ++-
 drivers/hid/hid-sensor-hub.c                       |  27 +-
 drivers/hid/hid-vivaldi-common.c                   |  91 +-
 drivers/hid/intel-thc-hid/Kconfig                  |   1 +
 drivers/hwmon/ads7871.c                            |   4 +-
 drivers/hwmon/dell-smm-hwmon.c                     |   9 +
 drivers/hwmon/hwmon.c                              |   7 +-
 drivers/hwmon/nct6775-core.c                       |  22 +-
 drivers/hwmon/sht3x.c                              |   4 +-
 drivers/hwmon/w83791d.c                            |   4 +-
 drivers/hwmon/w83792d.c                            |   4 +-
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
 drivers/iommu/vsi-iommu.c                          |  17 +-
 drivers/irqchip/Kconfig                            |   2 +-
 drivers/irqchip/irq-gic-v4.c                       |  39 +-
 drivers/memory/tegra/tegra186.c                    |   1 +
 drivers/memory/tegra/tegra210-emc-core.c           |  16 +-
 drivers/net/dsa/b53/b53_common.c                   | 209 ++++-
 drivers/net/dsa/b53/b53_priv.h                     |   4 +
 drivers/net/dsa/b53/b53_regs.h                     |   1 +
 drivers/net/dsa/b53/b53_srab.c                     |   2 +-
 drivers/net/dsa/bcm_sf2.c                          |   4 +
 drivers/net/dsa/ocelot/felix.c                     |  13 +-
 drivers/net/ethernet/broadcom/asp2/bcmasp.c        |   2 +-
 drivers/net/ethernet/broadcom/bcm4908_enet.c       | 143 ++-
 drivers/net/ethernet/broadcom/bcmsysport.c         |  20 +-
 drivers/net/ethernet/broadcom/bnxt/bnxt.c          |  47 +
 drivers/net/ethernet/broadcom/genet/bcmgenet.c     |  19 +-
 drivers/net/ethernet/broadcom/tg3.c                |  43 +-
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c |   4 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c   |  28 +-
 drivers/net/ethernet/freescale/gianfar.c           |   1 +
 drivers/net/ethernet/google/gve/gve.h              |  14 +-
 drivers/net/ethernet/google/gve/gve_adminq.c       |   4 +-
 .../net/ethernet/google/gve/gve_buffer_mgmt_dqo.c  |   4 +-
 drivers/net/ethernet/google/gve/gve_main.c         | 176 +++-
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
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h        |  21 +
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c    |   2 +-
 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c  |   3 +-
 .../mellanox/mlx5/core/steering/hws/fs_hws.c       |   2 +
 .../mellanox/mlx5/core/steering/sws/dr_icm_pool.c  |  32 +-
 drivers/net/ethernet/meta/fbnic/fbnic_csr.h        |   3 +-
 drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c    |   3 -
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c    |  11 +
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c   |  24 +-
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h   |   1 +
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c        |  16 +-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c       | 103 ++-
 drivers/net/ethernet/microchip/encx24j600.c        |   3 +-
 drivers/net/ethernet/qualcomm/qca_spi.c            |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac1000.h    |   2 +-
 .../net/ethernet/stmicro/stmmac/dwmac1000_dma.c    |   8 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c     |   8 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  18 +-
 drivers/net/phy/realtek/realtek_main.c             |   2 +-
 drivers/net/tun.c                                  |  70 +-
 drivers/net/usb/smsc75xx.c                         |   8 +
 drivers/net/wireless/ath/ath10k/core.c             |   1 -
 drivers/net/wireless/ath/ath10k/thermal.c          |   9 +-
 drivers/net/wireless/ath/ath10k/thermal.h          |   2 -
 drivers/net/wireless/ath/ath9k/wmi.c               |   5 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c       |  12 +-
 drivers/net/wireless/realtek/rtw89/core.c          |  12 -
 drivers/nvme/common/auth.c                         |   6 +-
 drivers/nvme/host/core.c                           |  11 +-
 drivers/nvme/host/multipath.c                      |   7 +
 drivers/nvme/host/nvme.h                           |  13 +-
 drivers/nvme/host/sysfs.c                          |   3 +
 drivers/nvme/host/tcp.c                            | 172 +++-
 drivers/nvme/target/admin-cmd.c                    |  51 +-
 drivers/nvme/target/fabrics-cmd.c                  |   3 +
 drivers/nvme/target/fc.c                           |  13 +-
 drivers/nvme/target/fcloop.c                       |   2 +
 drivers/nvme/target/io-cmd-file.c                  |  47 +-
 drivers/nvme/target/loop.c                         |   1 +
 drivers/nvme/target/pr.c                           |  10 +-
 drivers/nvme/target/tcp.c                          |  42 +-
 drivers/nvme/target/zns.c                          |   3 +-
 drivers/phy/Kconfig                                |   1 +
 drivers/phy/ingenic/phy-ingenic-usb.c              |   1 -
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c           |  31 +-
 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c |   3 +-
 drivers/phy/rockchip/phy-rockchip-snps-pcie3.c     |   9 +-
 drivers/phy/ti/phy-ti-pipe3.c                      |  63 +-
 drivers/reset/core.c                               |  69 +-
 drivers/reset/reset-scmi.c                         |   1 +
 drivers/reset/spacemit/reset-spacemit-k1.c         |  18 +-
 drivers/s390/block/dasd.c                          |   5 +-
 drivers/s390/block/dasd_alias.c                    |   2 +-
 drivers/s390/block/dasd_eckd.c                     |  66 +-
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
 drivers/spi/spi.c                                  |   4 -
 drivers/target/iscsi/iscsi_target_nego.c           |   6 +-
 drivers/target/target_core_alua.c                  |   7 +
 drivers/target/target_core_configfs.c              |  16 +-
 .../int340x_thermal/processor_thermal_device.h     |   3 +-
 .../int340x_thermal/processor_thermal_device_pci.c |   7 +-
 .../intel/int340x_thermal/processor_thermal_rfim.c |   3 +-
 drivers/ufs/core/ufs-debugfs.c                     |   8 +-
 drivers/ufs/core/ufs-hwmon.c                       |  12 +-
 drivers/ufs/core/ufs-sysfs.c                       |  67 +-
 drivers/ufs/core/ufs_bsg.c                         |   4 +-
 drivers/ufs/core/ufshcd-priv.h                     |   5 +
 drivers/ufs/core/ufshcd.c                          |  19 +-
 drivers/ufs/host/ufs-mediatek.c                    |  21 +-
 drivers/usb/cdns3/cdns3-gadget.c                   |   6 +-
 drivers/usb/gadget/function/f_hid.c                |  41 +-
 drivers/usb/gadget/function/f_uac1_legacy.c        |   8 +-
 drivers/usb/gadget/function/u_uac1_legacy.c        |  17 +-
 drivers/usb/host/xhci-hub.c                        |   6 +
 drivers/usb/host/xhci-ring.c                       |  85 +-
 drivers/usb/host/xhci.c                            |  27 +-
 drivers/vhost/net.c                                |   2 +-
 drivers/vhost/vhost.c                              |  12 +
 drivers/video/console/vgacon.c                     |   2 +
 drivers/video/fbdev/atafb.c                        |  18 +-
 drivers/video/fbdev/aty/radeon_base.c              |   3 +
 drivers/video/fbdev/cobalt_lcdfb.c                 |   3 +-
 drivers/video/fbdev/core/fbcon.c                   |  41 +-
 drivers/video/fbdev/core/fbcon.h                   |   1 +
 drivers/video/fbdev/fm2fb.c                        |   2 +-
 drivers/video/fbdev/macmodes.c                     |   2 +-
 drivers/video/fbdev/smscufx.c                      |  26 +-
 drivers/video/fbdev/sstfb.c                        |   3 +
 drivers/video/fbdev/valkyriefb.c                   |   3 +-
 drivers/video/fbdev/vfb.c                          |  18 +-
 drivers/w1/slaves/w1_therm.c                       |   8 +
 drivers/watchdog/npcm_wdt.c                        |  19 +-
 drivers/watchdog/stm32_iwdg.c                      |  29 +-
 fs/btrfs/btrfs_inode.h                             |   6 +
 fs/btrfs/delayed-inode.c                           |   3 +-
 fs/btrfs/direct-io.c                               |  22 +-
 fs/btrfs/extent_io.c                               |   7 +-
 fs/btrfs/extent_io.h                               |   3 +-
 fs/btrfs/fiemap.c                                  |   2 +
 fs/btrfs/file.c                                    |   7 +-
 fs/btrfs/inode.c                                   |  48 +-
 fs/btrfs/ioctl.c                                   |   3 +-
 fs/btrfs/reflink.c                                 |  60 +-
 fs/btrfs/send.c                                    |  98 ++-
 fs/btrfs/volumes.c                                 |   9 +-
 fs/btrfs/zstd.c                                    |   8 +-
 fs/buffer.c                                        |  20 +
 fs/crypto/keysetup.c                               |  14 +-
 fs/ext4/ext4_jbd2.c                                |  14 +-
 fs/ext4/extents-test.c                             |   2 +-
 fs/ext4/inline.c                                   |   6 +
 fs/ext4/xattr.c                                    |  12 +
 fs/fuse/dev.c                                      |  12 +-
 fs/fuse/dir.c                                      |  12 +-
 fs/fuse/file.c                                     |   5 +
 fs/fuse/fuse_dev_i.h                               |   3 +
 fs/fuse/readdir.c                                  |  27 +-
 fs/fuse/req.c                                      |  14 +-
 fs/fuse/virtio_fs.c                                |   9 +-
 fs/fuse/xattr.c                                    |   2 +-
 fs/hugetlbfs/inode.c                               |   2 +-
 fs/jbd2/journal.c                                  |   3 +
 fs/nfs/blocklayout/blocklayout.c                   |   6 +-
 fs/nfs/callback_proc.c                             |   2 +-
 fs/nfs/filelayout/filelayout.c                     |   4 +-
 fs/nfs/flexfilelayout/flexfilelayout.c             |  41 +-
 fs/nfs/flexfilelayout/flexfilelayout.h             |   3 +-
 fs/nfs/flexfilelayout/flexfilelayoutdev.c          |  16 +-
 fs/nfs/nfs4proc.c                                  |  19 +-
 fs/nfs/pnfs.c                                      |  32 +-
 fs/nfs/pnfs.h                                      |  14 +-
 fs/ocfs2/dlmfs/userdlm.c                           |  12 +-
 fs/ocfs2/dlmglue.c                                 |  19 +-
 fs/ocfs2/inode.c                                   |  17 +-
 fs/ocfs2/journal.c                                 |  30 +-
 fs/ocfs2/journal.h                                 |  17 +-
 fs/ocfs2/mmap.c                                    |  12 +-
 fs/ocfs2/ocfs2.h                                   |   1 +
 fs/ocfs2/super.c                                   |   1 +
 fs/smb/client/cifsfs.c                             | 127 ++-
 fs/smb/client/cifsglob.h                           |  18 +
 fs/smb/client/cifsproto.h                          |   4 +-
 fs/smb/client/cifssmb.c                            |  15 +-
 fs/smb/client/connect.c                            |  69 +-
 fs/smb/client/dfs.c                                |  77 +-
 fs/smb/client/file.c                               | 328 ++++++-
 fs/smb/client/misc.c                               |  22 +-
 fs/smb/client/netmisc.c                            |   3 +-
 fs/smb/client/readdir.c                            |   3 +-
 fs/smb/client/smb2file.c                           |  18 +-
 fs/smb/client/smb2pdu.c                            |  78 +-
 fs/smb/client/smb2transport.c                      |   7 +-
 fs/smb/client/trace.h                              |   1 +
 fs/smb/client/transport.c                          |   5 +
 fs/smb/server/smb2pdu.c                            |  82 +-
 fs/smb/server/smb_common.c                         |  34 +-
 fs/smb/server/smb_common.h                         |   5 +
 fs/smb/server/smbacl.c                             | 108 ++-
 fs/smb/server/vfs.c                                |   4 +
 fs/smb/server/vfs_cache.c                          |   7 +-
 fs/smb/server/vfs_cache.h                          |   2 +
 fs/xfs/xfs_bmap_util.c                             |  11 +-
 fs/xfs/xfs_rtalloc.c                               |   6 +-
 fs/xfs/xfs_super.c                                 |   2 +-
 fs/zonefs/file.c                                   |   9 +-
 include/asm-generic/tlb.h                          |   4 +-
 include/linux/arm-smccc.h                          |   7 +
 include/linux/bit_spinlock.h                       |   2 +-
 include/linux/bpf.h                                |  23 +-
 include/linux/btf.h                                |   1 +
 include/linux/efi.h                                |   3 +
 include/linux/filter.h                             |  14 +-
 include/linux/firmware/imx/sm.h                    |   6 +
 include/linux/ftrace.h                             |   2 +-
 include/linux/jbd2.h                               |   1 +
 include/linux/kasan.h                              |  15 +-
 include/linux/maple_tree.h                         |  48 +-
 include/linux/mm.h                                 | 128 ++-
 include/linux/net.h                                |   2 +-
 include/linux/nsc_gpio.h                           |   2 +-
 include/linux/perf_event.h                         |   1 +
 include/linux/pgtable.h                            |  24 +
 include/linux/sched/isolation.h                    |   2 +
 include/linux/skbuff.h                             |   2 +
 include/linux/srcu.h                               |  13 +-
 include/linux/uprobes.h                            |   5 +
 include/linux/userfaultfd_k.h                      |   5 +
 include/net/bluetooth/hci_core.h                   |   7 +
 include/net/bluetooth/l2cap.h                      |   6 +
 include/net/dropreason-core.h                      |   6 +
 include/net/inet_hashtables.h                      |   2 +
 include/net/ip_vs.h                                |   7 +-
 include/scsi/scsi_proto.h                          |   3 +
 include/trace/events/hugetlbfs.h                   |   2 +-
 include/trace/events/landlock.h                    |   6 +-
 include/vdso/math64.h                              |  13 +-
 kernel/bpf/arena.c                                 |  33 +-
 kernel/bpf/bpf_struct_ops.c                        |  20 +-
 kernel/bpf/btf.c                                   |  40 +-
 kernel/bpf/cgroup.c                                |  25 +-
 kernel/bpf/core.c                                  |  41 +-
 kernel/bpf/fixups.c                                |  18 +-
 kernel/bpf/helpers.c                               |  43 +-
 kernel/bpf/inode.c                                 |  10 +-
 kernel/bpf/syscall.c                               |  32 +-
 kernel/bpf/verifier.c                              |  79 +-
 kernel/cgroup/rstat.c                              |   1 +
 kernel/dma/coherent.c                              |  11 +-
 kernel/dma/pool.c                                  |   3 +-
 kernel/dma/swiotlb.c                               |  35 +-
 kernel/events/core.c                               |  44 +-
 kernel/events/uprobes.c                            |   9 +
 kernel/kprobes.c                                   |  55 +-
 kernel/liveupdate/kexec_handover_debugfs.c         |  47 +-
 kernel/rcu/tree_nocb.h                             |   6 +-
 kernel/sched/core.c                                |  51 +-
 kernel/sched/debug.c                               |   1 +
 kernel/sched/ext/ext.c                             | 122 ++-
 kernel/sched/ext/inlines.h                         |   2 +-
 kernel/sched/ext/internal.h                        |   5 +-
 kernel/sched/ext/sub.c                             |   9 +-
 kernel/sched/fair.c                                | 102 ++-
 kernel/sched/isolation.c                           |  11 +
 kernel/sched/sched.h                               |  10 +-
 kernel/sched/topology.c                            |   8 +-
 kernel/time/tick-sched.c                           |   6 +
 kernel/trace/bpf_trace.c                           |  14 +-
 kernel/trace/fgraph.c                              |  45 +-
 kernel/trace/ring_buffer.c                         |  56 +-
 kernel/trace/simple_ring_buffer.c                  |  26 +-
 kernel/trace/trace.c                               |  27 +-
 kernel/trace/trace.h                               |   2 +
 kernel/trace/trace_events.c                        |   6 +-
 kernel/trace/trace_events_filter.c                 |  98 ++-
 kernel/trace/trace_events_hist.c                   |  25 +-
 kernel/trace/trace_events_trigger.c                |   2 +
 kernel/trace/trace_events_user.c                   |  12 +
 kernel/trace/trace_osnoise.c                       |   8 +
 kernel/trace/trace_recursion_record.c              |  17 +-
 kernel/vhost_task.c                                |   9 +
 kernel/workqueue.c                                 |   9 +
 lib/crc/crc64-neon.c                               |  10 +-
 lib/fault-inject.c                                 |   8 +-
 lib/maple_tree.c                                   | 120 ++-
 lib/raid/xor/arm/xor-neon-glue.c                   |   3 +
 lib/raid/xor/arm/xor-neon.h                        |  16 +-
 lib/raid/xor/arm64/xor-eor3.c                      |  15 +-
 lib/raid/xor/arm64/xor-neon-glue.c                 |   5 +
 lib/raid/xor/arm64/xor-neon.h                      |  31 +-
 lib/raid/xor/xor-neon.c                            |  16 +-
 lib/test_xarray.c                                  |  70 ++
 lib/xarray.c                                       |   8 +-
 mm/damon/core.c                                    |   5 +-
 mm/damon/tests/sysfs-kunit.h                       |   9 +
 mm/filemap.c                                       |  35 +-
 mm/folio.c                                         |  26 +
 mm/gup.c                                           |  32 +-
 mm/huge_memory.c                                   |  68 +-
 mm/hugetlb.c                                       |  13 +-
 mm/internal.h                                      |   6 +-
 mm/kasan/common.c                                  |  13 +-
 mm/kasan/generic.c                                 |  17 +-
 mm/kasan/kasan.h                                   |  34 +-
 mm/kasan/kasan_test_c.c                            | 139 +++
 mm/khugepaged.c                                    |   6 +
 mm/memfd.c                                         |   7 +
 mm/memory-failure.c                                |  65 +-
 mm/memory.c                                        |  48 +-
 mm/mempolicy.c                                     |  13 +-
 mm/migrate.c                                       |  21 +
 mm/mmu_gather.c                                    |  10 +-
 mm/page_alloc.c                                    |  56 +-
 mm/page_alloc.h                                    |  19 +
 mm/rmap.c                                          |   4 +-
 mm/shmem.c                                         |  25 +-
 mm/slub.c                                          |  13 +-
 mm/swapfile.c                                      |   5 +
 mm/userfaultfd.c                                   |  96 ++-
 mm/vma.c                                           |  28 +-
 net/bluetooth/hci_core.c                           |  83 +-
 net/bluetooth/hci_debugfs.c                        |  32 +-
 net/bluetooth/hci_event.c                          |   9 +-
 net/bluetooth/hci_sync.c                           | 344 ++++++--
 net/bluetooth/l2cap_core.c                         | 108 +--
 net/bluetooth/l2cap_sock.c                         |   8 +-
 net/bluetooth/mgmt.c                               | 366 ++++++--
 net/bluetooth/mgmt_config.c                        |  10 +-
 net/bluetooth/mgmt_util.c                          |  23 +-
 net/bluetooth/msft.c                               | 118 ++-
 net/bluetooth/smp.c                                |  58 +-
 net/bpf/bpf_dummy_struct_ops.c                     |   2 +-
 net/bridge/br_input.c                              |  18 +-
 net/core/bpf_sk_storage.c                          |   4 +
 net/core/dev.c                                     |   4 +
 net/core/filter.c                                  |  23 +-
 net/core/skbuff.c                                  |  34 +-
 net/core/skmsg.c                                   |  16 +-
 net/core/sock.c                                    |   4 +-
 net/core/sock_map.c                                |  25 +-
 net/core/sock_reuseport.c                          |  16 +-
 net/dsa/tag_brcm.c                                 |   7 +-
 net/ieee802154/socket.c                            |   4 +
 net/ipv4/af_inet.c                                 |   5 +-
 net/ipv4/inet_connection_sock.c                    |  15 +-
 net/ipv4/ip_fragment.c                             |   2 +
 net/ipv4/ip_input.c                                |   6 +
 net/ipv4/syncookies.c                              |   7 +
 net/ipv4/tcp.c                                     |   2 +
 net/ipv6/af_inet6.c                                |   8 +-
 net/ipv6/calipso.c                                 |   5 +-
 net/ipv6/fib6_rules.c                              |   6 +
 net/ipv6/ip6_fib.c                                 |  14 +-
 net/ipv6/ip6_input.c                               |   4 +
 net/ipv6/ip6_offload.c                             |   8 +
 net/ipv6/ip6mr.c                                   |   2 +-
 net/ipv6/ipv6_sockglue.c                           |  87 --
 net/ipv6/mcast.c                                   |  10 +-
 net/ipv6/mcast_snoop.c                             |   3 +-
 net/ipv6/route.c                                   |  51 +-
 net/ipv6/syncookies.c                              |   6 +
 net/ipv6/udp.c                                     |   7 +-
 net/mac802154/llsec.c                              |   2 +
 net/mptcp/protocol.c                               |   3 +-
 net/netfilter/ipvs/ip_vs_conn.c                    | 135 +--
 net/netfilter/ipvs/ip_vs_ctl.c                     | 140 ++-
 net/netfilter/ipvs/ip_vs_ftp.c                     |  20 +-
 net/netfilter/ipvs/ip_vs_lblc.c                    |   8 +-
 net/netfilter/ipvs/ip_vs_lblcr.c                   |  13 +-
 net/netfilter/ipvs/ip_vs_sync.c                    |  44 +-
 net/openvswitch/flow.c                             |   3 +-
 net/packet/af_packet.c                             |  40 +-
 net/qrtr/ns.c                                      |  21 +-
 net/sched/bpf_qdisc.c                              |  27 +
 net/sctp/ipv6.c                                    |   5 +-
 net/sctp/socket.c                                  |  12 +-
 net/tls/tls_device.c                               |  10 +-
 net/tls/tls_main.c                                 |   6 +-
 net/xdp/xsk.c                                      |   3 +-
 net/xfrm/xfrm_interface_core.c                     |   8 +
 rust/Makefile                                      |   2 +-
 rust/kernel/iov.rs                                 |   2 +-
 rust/kernel/str.rs                                 |   4 +-
 security/commoncap.c                               |  45 +-
 security/keys/big_key.c                            |  16 +-
 security/keys/key.c                                |   4 +
 security/keys/keyctl_pkey.c                        |  21 +-
 security/keys/trusted-keys/trusted_caam.c          |   4 +-
 security/keys/trusted-keys/trusted_core.c          |  15 +-
 security/keys/trusted-keys/trusted_tee.c           |  86 +-
 security/landlock/access.h                         |  32 +-
 security/landlock/cred.h                           |   2 +-
 security/landlock/domain.c                         |  10 +-
 security/landlock/domain.h                         |  40 +-
 security/landlock/errata/abi-4.h                   |  21 +
 security/landlock/fs.c                             |   2 +-
 security/landlock/net.c                            |   2 +-
 security/landlock/ruleset.c                        |   6 +-
 security/landlock/ruleset.h                        |   5 +-
 security/landlock/syscalls.c                       |   4 +-
 security/selinux/hooks.c                           |   5 +-
 sound/core/oss/pcm_oss.c                           |   7 +-
 sound/core/pcm_native.c                            |  63 +-
 sound/core/sound_oss.c                             |  35 +-
 sound/core/timer.c                                 |  50 +-
 sound/firewire/fcp.c                               |   5 +-
 sound/firewire/fireworks/fireworks_transaction.c   |   4 +-
 sound/hda/codecs/realtek/alc269.c                  |  10 +-
 sound/hda/codecs/side-codecs/tas2781_hda_spi.c     |   1 +
 sound/hda/controllers/intel.c                      |   5 +-
 sound/soc/amd/acp/acp-legacy-common.c              |   5 +-
 sound/soc/codecs/aw88166.c                         |   2 +-
 sound/soc/codecs/aw88399-lib.c                     |   2 +-
 sound/soc/codecs/wm8962.c                          |   2 +-
 sound/soc/fsl/fsl_asrc.c                           |  24 +-
 sound/soc/fsl/fsl_asrc_dma.c                       |  46 +-
 sound/soc/fsl/fsl_asrc_m2m.c                       |  45 +-
 sound/soc/fsl/fsl_easrc.c                          |  12 +-
 sound/soc/qcom/qdsp6/audioreach.c                  |  10 +-
 sound/soc/qcom/qdsp6/q6apm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6asm-dai.c                   |   3 +
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c          |  14 +-
 sound/soc/qcom/qdsp6/topology.c                    |   4 +-
 sound/soc/sof/control.c                            |   5 +
 sound/usb/endpoint.c                               |   3 +
 sound/usb/quirks.c                                 |   6 +-
 tools/bootconfig/scripts/bconf2ftrace.sh           |  21 +-
 tools/bootconfig/scripts/ftrace2bconf.sh           |   5 +-
 tools/gpio/gpio-event-mon.c                        |   4 +-
 tools/gpio/gpio-hammer.c                           |   4 +-
 tools/gpio/lsgpio.c                                |   3 +-
 tools/lib/bpf/libbpf.c                             |  19 +-
 tools/objtool/check.c                              |   4 +
 tools/perf/builtin-record.c                        |   4 +-
 tools/testing/radix-tree/maple.c                   |  13 +-
 .../testing/selftests/bpf/test_kmods/bpf_testmod.c |   6 +-
 .../selftests/damon/sysfs_memcg_path_leak.sh       |   3 +
 .../selftests/drivers/s390x/uvdevice/Makefile      |  19 +-
 tools/testing/selftests/landlock/fs_test.c         |  54 ++
 tools/testing/selftests/ublk/.gitignore            |   1 +
 tools/testing/selftests/ublk/Makefile              |  10 +-
 tools/testing/selftests/ublk/batch.c               |   6 +-
 tools/testing/selftests/ublk/ctrl.c                | 268 ++++++
 tools/testing/selftests/ublk/kublk.c               | 273 +-----
 tools/testing/selftests/ublk/kublk.h               |  32 +
 tools/testing/selftests/ublk/test_generic_18.sh    |  69 ++
 tools/testing/selftests/ublk/ublk_cancel_ready.c   | 957 +++++++++++++++++++++
 tools/testing/shared/maple-shared.h                |  33 +
 tools/testing/vma/include/stubs.h                  |   4 +
 731 files changed, 11694 insertions(+), 4240 deletions(-)


