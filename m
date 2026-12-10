Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913403;
	b=CGovDuKNoYf9e/UpIiCenGPrAmJupxDsBxBNdNYd7sryC4eBp0TwdvBPhu09Gp+7aVw9
	 ODB7TWUp491rpJCmCuo/WanC6G0Q6QdoO1qHmqEn4FslwpKWVmKeVuoLkjew9+oC5L5E8
	 g2XjvTqAuaOepF97Vg3Xs6fjWYvz1Xtidv2oJ3HENe1qqTHGdqsSX3hk+reqe5tmULVq3
	 ENRY/hw0PoOfHq/OkQwMVCPPt2edbECWeU/4jc+9Au1jh6lCaGcEB4bjwIiIx+1D/O/P5
	 GwrSSy3LC6lYDgbsXZ3uY5MpjVdWACslXfdBZUYt1cbCCwPuyH86YlCu0TYb6BqbE9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FMSzB7JcIjqDcCltKQLY6KfH9pvFqJfvttQNVQh1f8U=;
	b=j6daiiPPGobjRXhjAGlXOTJaMz8TWXaxB/AbPcqQ1xJU6NaMbPC9HPxiFFPhnVb2t+qt
	 kKFiSuUMS/GJRhhJ5Qmx1YFxRcaLusKSCZggdR/VSUSnBbW5CLY4m/+XufVzLiQ2VqNG8
	 OOwzOs4M/ZVPkYXNG2fW8D6A5l9KT7gx+WDhSE5B8sNYYL5wknLGddqVEbBrzFEWECeLL
	 DejRNSPYcWl8cAt3EC1ceg/aZqWDbOQo5fsYGC5OFuu0ROtw7NItsH0HWV12O7c0ZZsPh
	 XUCeV8qRlS5QIjCrMoKVjUmLBrlcu6OokB5mZDZhNoZtEc6iY7FVk/P1DUOPiL5C3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fPXuYgot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB31606A330;
	Thu, 10 Dec 2026 14:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fPXuYgot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408C41F0092B;
	Thu, 10 Dec 2026 14:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913402;
	bh=FMSzB7JcIjqDcCltKQLY6KfH9pvFqJfvttQNVQh1f8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fPXuYgotbiVQu8aGu1VXRtRWgcb/t5uvDDif0t7apQls0fod3Waq+wzG1GaNMx+nT
	 GMlp0ngzrEB0/XRL2gNgRHiZL/4XkeFccx2d60KXrMJIRIqk9WBK/LWpTqaFyCtrLO
	 WW906NAYTSg744ylVwQXRgd1+TDhojCli7+wDdPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.18 485/588] cgroup: Fix divide error on long fractions in cgroup_parse_float()
Date: Thu, 10 Dec 2026 14:39:17 +0100
Message-ID: <20261210134044.258005124@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Down <chris@chrisdown.name>

commit 4ac4766e93f3873844ce4522d84c95e67f6dd2ad upstream.

cgroup_parse_float() parses the decimal values written to
cpu.uclamp.min, cpu.uclamp.max and io.cost.qos. When there are too many
digits, it rounds the fraction with:

  frac = DIV_ROUND_CLOSEST_ULL(frac, power_of_ten(flen - dec_shift));

do_div() takes a 32-bit divisor, so power_of_ten() is
truncated to its low 32 bits. That gives the wrong divisor from
10^10 onwards and zero at 10^32, because 2^32 divides 10^32.

This means that as it is now, writing "0." followed by 34 zeros to
cpu.uclamp.min or cpu.uclamp.max divides by zero.

The files belong to whoever owns the cgroup, so the owner of a
delegated subtree can do the same without any privilege:

  # mkdir /sys/fs/cgroup/d
  # cd /sys/fs/cgroup/d
  # chown 1000:1000 . cgroup.procs cgroup.subtree_control cgroup.threads
  # echo +cpu > cgroup.subtree_control
  # setpriv --reuid=1000 --regid=1000 --clear-groups sh
  $ mkdir x
  $ echo 0.0000000000000000000000000000000000 > x/cpu.uclamp.min

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  CPU: 3 UID: 1000 PID: 178 Comm: sh Not tainted 7.4.0-rc1
  RIP: 0010:cgroup_parse_float (kernel/cgroup/cgroup.c:7553)
  RCX: 0000000000000000
  Call Trace:
   cpu_uclamp_write (kernel/sched/core.c:9677 kernel/sched/core.c:9700)
   kernfs_fop_write_iter (fs/kernfs/file.c:345)
   vfs_write (fs/read_write.c:595 fs/read_write.c:687)
   ksys_write (fs/read_write.c:739)
   do_syscall_64 (arch/x86/entry/syscall_64.c:84)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Unfortunately the writer dies holding the kernfs active reference on
cpu.uclamp.min, so subsequent operations deadlock in kernfs_drain(),
even in unrelated cgroups:

  task:rmdir state:D
   kernfs_drain (fs/kernfs/dir.c:539)
   __kernfs_remove (fs/kernfs/dir.c:1578)
   kernfs_remove_by_name_ns (fs/kernfs/dir.c:1796)
   cgroup_addrm_files (kernel/cgroup/cgroup.c:4596)
   css_clear_dir (kernel/cgroup/cgroup.c:1770)
   kill_css_sync (kernel/cgroup/cgroup.c:6274)
   cgroup_destroy_locked (kernel/cgroup/cgroup.c:6394)
   cgroup_rmdir (kernel/cgroup/cgroup.c:6442)
   [...]
  task:mkdir state:D
   __mutex_lock (kernel/locking/mutex.c:821)
   cgroup_kn_lock_live (kernel/cgroup/cgroup.c:1713)
   cgroup_mkdir (kernel/cgroup/cgroup.c:6161)
   [...]

To fix this, stop scanning the fraction as a number, and leave any
trailing digits alone. That avoids needing to divide, and thus the risk
of overflow.

(Dividing with div64_u64() and capping the exponent would also solve
this, but it would keep scanning the fraction into an s64, which long
fractions can still overflow. kstrtodec64() truncates rather than
rounds and is inconveniently too new for most stable trees, so let's do
it this way.)

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/cgroup/cgroup.c |   29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -32,6 +32,7 @@
 
 #include <linux/bpf-cgroup.h>
 #include <linux/cred.h>
+#include <linux/ctype.h>
 #include <linux/errno.h>
 #include <linux/init_task.h>
 #include <linux/kernel.h>
@@ -7242,18 +7243,28 @@ static u64 power_of_ten(int power)
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
 	s64 whole, frac = 0;
-	int fstart = 0, fend = 0, flen;
+	int wlen = 0;
+	unsigned int i;
+	const char *p;
 
-	if (!sscanf(input, "%lld.%n%lld%n", &whole, &fstart, &frac, &fend))
-		return -EINVAL;
-	if (frac < 0)
+	if (sscanf(input, "%lld%n", &whole, &wlen) != 1)
 		return -EINVAL;
 
-	flen = fend > fstart ? fend - fstart : 0;
-	if (flen < dec_shift)
-		frac *= power_of_ten(dec_shift - flen);
-	else
-		frac = DIV_ROUND_CLOSEST_ULL(frac, power_of_ten(flen - dec_shift));
+	p = input + wlen;
+	if (*p == '.')
+		p++;
+
+	for (i = 0; i <= dec_shift; i++) {
+		int digit = 0;
+
+		if (isdigit(*p))
+			digit = *p++ - '0';
+
+		if (i < dec_shift)
+			frac = frac * 10 + digit;
+		else if (digit >= 5)
+			frac++;
+	}
 
 	*v = whole * power_of_ten(dec_shift) + frac;
 	return 0;


