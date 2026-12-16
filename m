Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445250;
	b=fJJ4aR58ltPrNcfdBHG48Cf/H7drZgUx4+B9WPWee74npXWKbUbcUauQ6bi/CxsRvJV7
	 nDCFjBTuflzFZgfj0Zdoi7Qmo1sGauDPE89ATaMc+JwUjskZnDoqnn6Q3dD1dk4tvM3px
	 ZvxXV1/HQkhoq9O5ra/g8Q8i7Rfh8oyQ3zU0hBuee5iNYAdxgsKvbvIPgkggfn98a2pM1
	 Qfyr86rjQln/RqLuLkQqh1zjtBJVMcjrrl1Ni5QEIvTnOX8WaxwT261lCWqqB+PKK0Hi5
	 Bez7Lp8jxKfchnsI842l5kzourGxOlpl3+twmtsdd7mpW7QRIyBf1z0wV5Y7upbGwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RZ1XiLOSMhOhN6m+di+P9n9APCkPEk8S5LyYck/x2ww=;
	b=1gUep3LUENd/vKxM+5RVpp+v00aAwmryVq4roZNi3q/dhI/9T9sh4QqWR1rnXy30zUEJ
	 WNkPnJ9PXEuOrLy+6neEPj65ZfkWFX662jYUSEoMetMyehCZpGSqme22HcflkUTgzzMlV
	 UyzqjVUluewfGppQ1TwBsXCo7upN1yCnF0J6MVJKVM8c1q0fNuEudIa9UIAZZEINsJcXG
	 miNQd7RS9cHCrd5atCvJfVcrkMgaHDjPuDjNc6QQAau7fVlATtyMH/xRcNKk5im4K3uDN
	 +5LJWVohak+sPdnhgcWHglfsRTzLCOrZSn6miBdgSj2HfUPOEBaDxxOHHGB6mbPZheQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYYeiq8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F86B606A320;
	Wed, 16 Dec 2026 18:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYYeiq8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21E51F00936;
	Wed, 16 Dec 2026 18:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445250;
	bh=RZ1XiLOSMhOhN6m+di+P9n9APCkPEk8S5LyYck/x2ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uYYeiq8TfQfUdqhejd7mFIpcDeszDvOZ/q1gEgfaW+q0nvLPUJgNsjIjAzu0kgv13
	 lAAgYy8kSlFWCtBi6wDBw/EP/PsoOEsFPwKw1Ql12x0diLx2MYeZzThkaK40HBaq3i
	 1pBw9ixtpjULRWMVyth700u7aaJMY3SUXBHcIkHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shashank Mohan Jain <jain.sm@gmail.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 357/540] ipv6: fix ioam6_id_wide sysctl on 32-bit architectures
Date: Wed, 16 Dec 2026 15:50:14 +0100
Message-ID: <20261216145256.180557914@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shashank Mohan Jain <jain.sm@gmail.com>

[ Upstream commit a8710eac64316fc48f29eb3c2ae0746af2100e2e ]

net.ipv6.ioam6_id_wide stores a u64 (netns_sysctl_ipv6.ioam6_id_wide),
but its table entry uses proc_doulongvec_minmax() with .maxlen =
sizeof(u64) and .extra2 pointing at a u64. On 32-bit, unsigned long is
4 bytes, so the handler treats the field as a vector of two 32-bit
values and reads the u64 max through an unsigned long pointer:

 - reading prints two numbers ("4294967295 16777215" by default on
   little-endian);
 - writing one value only replaces one half of the u64: on
   little-endian "echo 5 >" leaves 0x00ffffff00000005; on big-endian it
   sets the upper half, and the range check uses the upper word of
   ioam6_id_wide_max (0x00ffffff).

The wide namespace ID emitted in IOAM trace data is then not the
configured value. Same class of issue as commit 162cf592b577
("net/smc: fix limit_smc_hs sysctl on big-endian architecture").

There is no u64 variant of proc_doulongvec_minmax(), so add a small
local handler. On 64-bit it calls proc_doulongvec_minmax() as before,
so nothing changes there. On 32-bit it goes through proc_dostring() and
kstrtou64(): it reads and writes one value, parses it with base 0
(decimal, hex or octal), accepts surrounding white space, and returns
-EINVAL for a value above IOAM6_DEFAULT_ID_WIDE, for a write of only
"\n", and for a write of 24 bytes or more. A generic u64 helper in
kernel/sysctl.c would be a larger change for net and stable; it can
follow in net-next.

The 32-bit parser is not identical to proc_doulongvec_minmax() for
unusual input: a second value after a space is rejected rather than
ignored, and a leading "+" is accepted. As the sysctl did not work on
32-bit before, this only affects input that was already broken there.

The bug was discovered by an AI coding agent (Claude Code) reading the
code. It was confirmed and the fix tested on i386 and x86_64 kernels
under QEMU, with a small static test program as init: before the fix,
i386 reads "4294967295 16777215", and after "echo 5" it reads
"5 16777215". With the fix, i386 reads and writes a single 64-bit value,
and x86_64 behaves exactly as before. No kernel change was needed to
reproduce it.

Fixes: 9ee11f0fff20 ("ipv6: ioam: Data plane support for Pre-allocated Trace")
Signed-off-by: Shashank Mohan Jain <jain.sm@gmail.com>
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Link: https://patch.msgid.link/20261123023036.88754-1-jain.sm@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Removed const from the table parameter and temporary struct ctl_table in proc_ioam6_id_wide() to match the older sysctl API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/sysctl_net_ipv6.c | 49 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/sysctl_net_ipv6.c b/net/ipv6/sysctl_net_ipv6.c
index 94a0a294c6a1d..aa38e77a5ddd2 100644
--- a/net/ipv6/sysctl_net_ipv6.c
+++ b/net/ipv6/sysctl_net_ipv6.c
@@ -30,6 +30,53 @@ static u32 rt6_multipath_hash_fields_all_mask =
 static u32 ioam6_id_max = IOAM6_DEFAULT_ID;
 static u64 ioam6_id_wide_max = IOAM6_DEFAULT_ID_WIDE;
 
+/* unsigned long is 32-bit on some arches, so handle the u64 here */
+static int proc_ioam6_id_wide(struct ctl_table *table, int write,
+			      void *buffer, size_t *lenp, loff_t *ppos)
+{
+	u64 *valp = table->data;
+	char buf[24] = "";
+	struct ctl_table tmp = {
+		.procname	= table->procname,
+		.data		= buf,
+		.maxlen		= sizeof(buf),
+	};
+	loff_t pos = *ppos;
+	u64 val;
+	int ret;
+
+	/* on 64-bit, unsigned long is a u64: keep the generic handler */
+	if (IS_ENABLED(CONFIG_64BIT))
+		return proc_doulongvec_minmax(table, write, buffer, lenp, ppos);
+
+	if (!write) {
+		snprintf(buf, sizeof(buf), "%llu", READ_ONCE(*valp));
+		return proc_dostring(&tmp, write, buffer, lenp, ppos);
+	}
+
+	/* an empty write changes nothing, as with proc_doulongvec_minmax() */
+	if (!*lenp)
+		return 0;
+
+	/* reject what may not fit in buf, proc_dostring() would truncate it */
+	if (*lenp >= sizeof(buf))
+		return -EINVAL;
+
+	ret = proc_dostring(&tmp, write, buffer, lenp, ppos);
+	if (ret)
+		return ret;
+
+	/* a lone "\n" is invalid, a continued write in strict mode is ignored */
+	if (!buf[0])
+		return pos ? 0 : -EINVAL;
+
+	if (kstrtou64(strim(buf), 0, &val) || val > ioam6_id_wide_max)
+		return -EINVAL;
+
+	WRITE_ONCE(*valp, val);
+	return 0;
+}
+
 static int proc_rt6_multipath_hash_policy(struct ctl_table *table, int write,
 					  void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -210,7 +257,7 @@ static struct ctl_table ipv6_table_template[] = {
 		.data		= &init_net.ipv6.sysctl.ioam6_id_wide,
 		.maxlen		= sizeof(u64),
 		.mode		= 0644,
-		.proc_handler	= proc_doulongvec_minmax,
+		.proc_handler	= proc_ioam6_id_wide,
 		.extra2		= &ioam6_id_wide_max,
 	},
 	{ }
-- 
2.53.0



