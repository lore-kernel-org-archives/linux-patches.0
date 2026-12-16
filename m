Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436632;
	b=JCJgyVms13KeaGrJYuPOrxqxINtX5Ux9O64L1FqlzRfdNHHhAvScGHY1hsB2Oq+Iy//f
	 b2z1NDM37Sj9zJCxpMPRD0uJeXEvcSWso9867dhWsUUq4LiQbvJXA5hOQpFaft+xFVmhH
	 nfh2Bfbo+4RuWtnW7mW97+qg8P2KyWmt6HMhhJ/5zw0JMI05Q9geDuds4AOfLdyLI4mk/
	 cnh/bIzif5VwhmHBgStdpXfapuBDdD64ncCMTzSJkc6OeYnW4T4U6aYehxDAFXXP7MdoU
	 PsnGqSh2aVQHHPIcw1JMU1zVj0YdfV2DnGFZ/kb8WGBK66DcfAol2e56LfFnaYvzBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXoa3Wgg+wbWu+Sdl5WpWDicbo9hGG/Nx43qrKHT0Vk=;
	b=cOGzva//+IR45YjUa0y4p66UkZNTp/KGVokw/8Kn1DbRZgkzfnTqM18gWiLLXeiVNX67
	 oUjrnhlABDJpJGE8bzvM+FcUTQqyQLFflMoUX4i0j1DBU/ywZKFePl+UQGxoUooqzC/Sh
	 8JefXXf9YREFpxp7+mt4GhsDBTwmBlBue7IiTc51QVLPgF9kVwPR/iQVRhVm4bXeWMgfT
	 PMBRqhlSB6+Re37tJaU6L2GN6SBpDSbjC1CgyQMDgygkriZ4YwgPLEhSWSz2lPA72z2wj
	 S30WSvWzJoCNhY39Cgu5ko+IMVNAMyLKKDbuEUKVJhWI+XYwqI0MlUXBVJxPXk/gKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zuNMq6Ga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4C5606A320;
	Wed, 16 Dec 2026 15:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zuNMq6Ga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42651F01562;
	Wed, 16 Dec 2026 15:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436632;
	bh=IXoa3Wgg+wbWu+Sdl5WpWDicbo9hGG/Nx43qrKHT0Vk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zuNMq6GaUlXpnRLKJEXKF8BBKnPQB/dOQpj+8F+/1+sp9I+6rCQtp0so/jrry+Uu0
	 PufeuBh246qKW9bPLpKzxXDKHEqUZONMwvmcSUxaEEGtarPyQdMRD+kn5zVOc0HfOz
	 pP1BQXItts0l1MRl0doE3jbBrZJ6ZMZVK5FkIJBk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1106/1124] cgroup: Preserve sign for fractional input
Date: Wed, 16 Dec 2026 15:54:07 +0100
Message-ID: <20261216145410.562578495@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhiqi Zhang <zhiqizhangg@gmail.com>

[ Upstream commit f7d2a428108d90a4e3fdd2c4d7e4660e780855ff ]

cgroup_parse_float() parses the whole part with sscanf() and accumulates
and rounds the fractional digits separately. The sign is only carried by
the whole part, so "-0.5" is composed as 0.5 and "-1.5" as -0.5. If the
fraction rounds up to a whole unit, "-1.999" at two decimal places is
composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Read the leading sign once, after skipping whitespace, and parse the
whole part with unsigned sscanf(). Compose the scaled unsigned magnitude
with overflow checks, reject results above S64_MAX, and then apply the
sign once at the end. This also rejects a large whole part that used to
wrap during composition and be accepted as a small positive value.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero, long negative fractions,
whitespace after the sign, and whole-part overflow.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Cc: stable@vger.kernel.org # v5.3+
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/cgroup/cgroup.c                    |   25 ++++++++++++++++++++++---
 tools/testing/selftests/cgroup/test_cpu.c |    9 +++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)

--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -36,6 +36,7 @@
 #include <linux/magic.h>
 #include <linux/mutex.h>
 #include <linux/mount.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/proc_fs.h>
 #include <linux/rcupdate.h>
@@ -7545,12 +7546,19 @@ static u64 power_of_ten(int power)
  */
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
-	s64 whole, frac = 0;
+	u64 whole, frac = 0, scale, abs_v;
 	int wlen = 0;
 	unsigned int i;
 	const char *p;
+	bool negative = false;
 
-	if (sscanf(input, "%lld%n", &whole, &wlen) != 1)
+	input = skip_spaces(input);
+	if (*input == '-') {
+		negative = true;
+		input++;
+	}
+
+	if (sscanf(input, "%llu%n", &whole, &wlen) != 1)
 		return -EINVAL;
 
 	p = input + wlen;
@@ -7569,7 +7577,18 @@ int cgroup_parse_float(const char *input
 			frac++;
 	}
 
-	*v = whole * power_of_ten(dec_shift) + frac;
+	scale = power_of_ten(dec_shift);
+	if (check_mul_overflow(whole, scale, &abs_v) ||
+	    check_add_overflow(abs_v, frac, &abs_v))
+		return -ERANGE;
+
+	if (abs_v > S64_MAX)
+		return -ERANGE;
+
+	if (negative)
+		*v = -(s64)abs_v;
+	else
+		*v = abs_v;
 	return 0;
 }
 
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,15 @@ static int test_cpucg_uclamp_parse(const
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "- 0.5", NULL },
+		{ "- 0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
+		{ "-18446744073709551615", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },


