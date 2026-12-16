Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433819;
	b=fsKre8TtipwSjWggOtLf0lE5oAE1YAQ+ACbPva37e4Im9MGSYqOwh4Dql0J6Gcts5VQw
	 VpKOUb17PrrOM2y97wvOiP8gl3w1hy7OIJdw56B9huG2haW5pi8qfe9xPFZ72H+BRk9EX
	 O6+DLH7Nxn9Hx5m6lgQQH8ZbWDmSIeqW1X6LtXRnO9vYfip66SC+WmcJsxHrsJxUs5C+w
	 dzIRiBjM3YKNcztHGQxgeR/2eucCSpCV8UYW3ozsI+zVRH9XNVRqSUh42TTzAM50mG9FU
	 1UfaQNKH271DY10kXsPo0QZCot5Au1GlLXYEwLqOSD8xFowDwj76+x0JcrV0nzDFzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gt1du/YZyaWsG4x9o/jwyuOAVWq4wyXt3funD9ezxfc=;
	b=dnp+ePtqqRtkd5Ht1/y1GQAnt0V75v+zw+b98GAT7Zk8K9IiHprrz4rn8aZLeIrmGCMi
	 KWLdST/z/r+SklHqTs3NINmJy/BEV2nlWXU1Ys6d9a+KWv50ALA9BQPGXrghQYKKMCopi
	 MTO6e0MN6iPLF69CKVMzBn17O8++PICPWZAJAEX6rl/FaPbxb6EET4Sp7bT+yh2W9dw9a
	 K/wmc+gzrsQcTl+fCmNpYP9ZKVM4RXvcvNRqNiwXAwZPUMAuO4olSknuJn1xO/nwLWsf+
	 sezwkjiU3+zVA1XkNlp758XBZquMb0SzpG21gE1hylOKbT4jzK17M8vZjfvtTG0IpRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="d5I83+9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763AD606A33E;
	Wed, 16 Dec 2026 15:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5I83+9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11801F0156A;
	Wed, 16 Dec 2026 15:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433819;
	bh=Gt1du/YZyaWsG4x9o/jwyuOAVWq4wyXt3funD9ezxfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5I83+9/Dd69Ardf/BA/WQmhYUlkYUQiXviobQdZm8Jpfdgh2Psbwec9YWi+Poa9u
	 rGnpYOv3DDDf9sF5Qo0KWn2/ecDqjH8KFBPeGG7NxScZzU/JnQh/v44DjYZ30CBjKa
	 VKt2DPwXswVXcCIP6WSdS2Fyu8uTU3nOAsyMZBhY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Joel Granados <joel.granados@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0333/1124] sysctl: Do jiffy / ms conversion in ulong space
Date: Wed, 16 Dec 2026 15:41:14 +0100
Message-ID: <20261216145350.783078608@linuxfoundation.org>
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

From: Joel Granados <joel.granados@kernel.org>

[ Upstream commit 9fcdf40e0d7c58478d88d3e1ca69fec8badda0fd ]

Replace jiffies_to_msecs & msecs_to_jiffies calls with sysctl specific
converters. Removes the need to handle overflow corner cases when moving
to and from the unsigned int and the unsigned long spaces.

Handle the unsigned long overflow in the sysctl specific converters
(sysctl_jiffies_to_msecs & sysctl_msecs_to_jiffies). The unsigned int
overflow is handled in the generic sysctl int converters (e.g.
proc_int_u2k_conv_uop).

Round up on writes and down on reads for both unsigned int and unsigned
long types.

This is the behavior being fixed:

SUL="/proc/sys/net/rxrpc/idle_conn_fast_expiry"
SSI="/proc/sys/debug/test_sysctl/int_ms_jiffies"

1. Before
    # HZ = 300, CONFIG_TEST_SYSCTL=y & CONFIG_AF_RXRPC=y
    echo 1 > $SSI; cat $SSI           # -> 4
    echo 4 > $SSI; cat $SSI           # -> 7
    echo 7 > $SSI; cat $SSI           # -> 10
    echo 10 > $SSI; cat $SSI          # -> 10

    echo 4 > $SUL; cat $SUL           # -> 3
    echo 3 > $SUL; cat $SUL           # echo: write error: Invalid argument

    # HZ = 100, CONFIG_TEST_SYSCTL=y & CONFIG_AF_RXRPC=y
    echo 2147483648 > $SUL; cat $SUL  # -> 4294967276
    echo 5000000000 > $SUL; cat $SUL  # -> 4294967276

2. Now
    # HZ = 300, CONFIG_TEST_SYSCTL=y & CONFIG_AF_RXRPC=y
    echo 1 > $SSI; cat $SSI           # -> 3
    echo 3 > $SSI; cat $SSI           # -> 3
    echo 4 > $SSI; cat $SSI           # -> 6
    echo 6 > $SSI; cat $SSI           # -> 6
    echo 7 > $SSI; cat $SSI           # -> 10
    echo 10 > $SSI; cat $SSI          # -> 10

    echo 4 > $SUL; cat $SUL           # -> 6
    echo 6 > $SUL; cat $SUL           # -> 6

    # HZ = 100, CONFIG_TEST_SYSCTL=y & CONFIG_AF_RXRPC=y
    echo 2147483648 > $SUL; cat $SUL  # -> 2147483650
    echo 5000000000 > $SUL; cat $SUL  # -> 5000000000

Fixes: afdf35cfae0d ("sysctl: Fix type truncation in sysctl_msec_to_jiffies")
Fixes: b96b5c6708ea ("sysctl: Replace do_proc_do{int,ulong,uint}vec with do_proc_vec")

Reported-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://lore.kernel.org/all/20261102111516.1398262-2-thnkslprpt@gmail.com
Signed-off-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/time/jiffies.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/kernel/time/jiffies.c b/kernel/time/jiffies.c
index 9b3487d40cd6a..08abdd2ad207b 100644
--- a/kernel/time/jiffies.c
+++ b/kernel/time/jiffies.c
@@ -136,11 +136,19 @@ static int sysctl_k2u_int_conv_userhz(bool *negp, ulong *u_ptr, const int *k_ptr
 	return proc_int_k2u_conv_kop(u_ptr, k_ptr, negp, sysctl_jiffies_to_clock_t);
 }
 
+/*
+ * Calc ms <-> jiffies conversions for sysctls in unsigned long arithmetic.
+ * Think hard about using the non-sysctl converters (msecs_to_jiffies &
+ * jiffies_to_msecs) as the interaction between ulong and uint is not trivial.
+ */
 static ulong sysctl_msecs_to_jiffies(const ulong val)
 {
-	if (val > jiffies_to_msecs(MAX_JIFFY_OFFSET))
-		return MAX_JIFFY_OFFSET;
-	return msecs_to_jiffies(val);
+	ulong secs = val / MSEC_PER_SEC;
+
+	if (secs >= ULONG_MAX / HZ)
+		return ULONG_MAX;
+
+	return secs * HZ + DIV_ROUND_UP((val % MSEC_PER_SEC) * HZ, MSEC_PER_SEC);
 }
 
 static int sysctl_u2k_int_conv_ms(const bool *negp, const ulong *u_ptr, int *k_ptr)
@@ -150,7 +158,12 @@ static int sysctl_u2k_int_conv_ms(const bool *negp, const ulong *u_ptr, int *k_p
 
 static ulong sysctl_jiffies_to_msecs(const ulong val)
 {
-	return jiffies_to_msecs(val);
+	ulong secs = val / HZ;
+
+	if (secs >= ULONG_MAX / MSEC_PER_SEC)
+		return ULONG_MAX;
+
+	return secs * MSEC_PER_SEC + (val % HZ) * MSEC_PER_SEC / HZ;
 }
 
 static int sysctl_k2u_int_conv_ms(bool *negp, ulong *u_ptr, const int *k_ptr)
-- 
2.53.0



