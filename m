Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916669;
	b=vhAPWUHIJfSjhnoPj/sDUsgvTIhCE2EgTrve2a62X3OgYLFI/cmMfNWM4po0jMA5Zl5S
	 PojTXO24XWHsewCvF9R50Yfxthr/0hos1Wue4F0i2E4pyu49k8DCu8Wz2rSPDM6Z3iz5X
	 EEbcQjIj/aP738E4vJZQ/fMDy+KCfx9revtZu0yPiLGyfJyCcsyeOyVFDkL8hukjSg6DZ
	 z4caJ1fwzzUPy5AfBJpvc2Yud+c54hW7mmbA+UezezktIh2Wy33yrShivPFSoNBynyOJf
	 qNNvDoZkLH9hDUXydioWULPKduH8562LVbKXHHkFKksgAsrSJtL2latRflfU9vKuUAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9e+BHkz0alh94eWSGfjR/NQDypWcyMdXlD+dE1bAyrQ=;
	b=QN2MKUXZxu4CQXfFfHx3B/RVmLgoYVZcy7B1ChjwQcBpwvMlTwABjQlhPAVYWncC9kpy
	 8M7k6pY3lLJ72QupdKpGo1pFm6GkRTyHPzDqdz4V5MpTxjTIvf+G0h0PWQUmSCp2qKdRf
	 dNftzeJSvGPZH6+iGJ2GGokRbPmxaf5ZTWiY7UaDal5ZUDBGMXDmKxzGQMtrSLBnATH9a
	 b2KPG5OSw8Vul0ZxpSfD1pIOLclSFjmCBjdAESTXyXzlbaQwYJNcLu1VeClsaqgpklRAK
	 DsrTRx6smGC3nYdVbzlwZODLPizvXJsTzBEalQhfdJROwTX7keFoXpvi9De6OgUpOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sdvaYu/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD53E606A31A;
	Thu, 10 Dec 2026 15:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sdvaYu/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021E41F00A04;
	Thu, 10 Dec 2026 15:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916669;
	bh=9e+BHkz0alh94eWSGfjR/NQDypWcyMdXlD+dE1bAyrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sdvaYu/K08tnya/Vn0aTSlCt8Jf2PXcbGCE4P5H1oC9vAPCdEFdAVLYJexHVd3OtA
	 sIKQ2Wpqkqs9w/VuBJGdA5lfrhT9wY2gnZskz8z8KERMVbdaToq2PAFln+SNrhpfMz
	 iy+SBiLGplgDKsNJB0sickoH3TkkGYrjxurf0Kdc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.6 457/502] cgroup: Fix divide error on long fractions in cgroup_parse_float()
Date: Thu, 10 Dec 2026 14:40:05 +0100
Message-ID: <20261210134035.223391530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -6980,18 +6981,28 @@ static u64 power_of_ten(int power)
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


