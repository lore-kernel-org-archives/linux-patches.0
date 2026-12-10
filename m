Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916055;
	b=c7Zi5RHssfXfsKYtklK40YePreEHZ3S/Y/ymkHrQNWI2HevwnCkVxTvs4RAX3z1raLDK
	 lTKFduvyLiDqhQXUs52sFIbcqa33U8raF5m8qa8qb6Q8p744cF7ZyFZE4ezjXlqTrSQi5
	 B+ZLpvz/ggbEJExn1TSJIN3fVp6bB8IbQRe3cdVl2IkTOvkFRYHL3AtlxkSdeBk5AuepE
	 H1ByV8ixKrImbx5AYuElJSimW2NmEIgoRmJS4Fg8S9Ta4LTzJ2pwk/F8Rv78wjHk7EIyE
	 U23AeGO/A1Sp3X1+30AiPi/cZLbcmjTyZmdNXdjk6URcioBGwrwSMMq8VzvNhPU9+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=u8g+5GvheiJ9ILgFUrqsh7SqX3jlXWvugqu1437WY7k=;
	b=cveR6qIpK0wNO8FVjh8t3Fqm1pLdc82/FU6Qi99u+6pUzTwfql2i0jD1LCJLkHM+N3y6
	 pMrcFQ9NuOoT9NdSI6aGP/OLtyCuO3bKXMDGBYbhSwi6fBg6i14UXZVVx/Y5YE8MdcYet
	 Ujb4MjTha8a2Fo+7sxuFiKUM8B3Jj3hjAhtyHPNHHK9NtWLhqb8PxM3esXSnNWgxJiyWi
	 FMAfyMJMph1EtgB2ki7ONlSv9CJTlk9IAbdvuaGlZ8PS7TSCcXhToLiqjIW2mb+Jp8QLm
	 PFVhi7/O713564YE2elIB2ItryogJnsBn3WaMboNyl89jFKlJkCUvH9f7g1uFDIVzXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CVpLvJR6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF01A606A31D;
	Thu, 10 Dec 2026 15:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CVpLvJR6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04CBF1F0092B;
	Thu, 10 Dec 2026 15:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916055;
	bh=u8g+5GvheiJ9ILgFUrqsh7SqX3jlXWvugqu1437WY7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVpLvJR6FC7QtmONESgMWKdWhWCDzpRtpnwHns6/RWF1PILK8WA5/qe5DkGSv2uL+
	 i23QIZH0O2fuG7amreKlMu75bmCix7ErNflQwJw19xakmvoywz/+FTMZPCON5gvM/9
	 kMQN9oYOXyk0GZpwPZ4pew86RTIv4FDXGZ9BN5qI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	James Hilliard <james.hilliard1@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 245/502] ptp: vclock: preserve missing hardware timestamps
Date: Thu, 10 Dec 2026 14:36:33 +0100
Message-ID: <20261210134029.705881470@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 63787dfd1b5ae720cc30dab5e66c8e4d81ff7391 ]

Socket timestamp delivery converts hardware timestamps to a bound
virtual clock before checking whether a hardware timestamp is present.
A zero timestamp means that the packet has no hardware timestamp, but
timecounter_cyc2time() can turn that zero into a nonzero virtual time.
The socket then reports a hardware timestamp which was never supplied.

Return zero without conversion when the input timestamp is absent.
This also covers skb_get_tx_timestamp(), which checks for an absent
timestamp after the same conversion.

This was identified during review of virtual clock sampling changes.

Fixes: d7c088265588 ("net: socket: support hardware timestamp conversion to PHC bound")
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Link: https://patch.msgid.link/20261026-ptp-vclock-sampling-v6-5-e705612541f1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adjusted the header comment hunk because the original comment lacked a colon after “Returns”. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ptp/ptp_vclock.c         | 2 ++
 include/linux/ptp_clock_kernel.h | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index 16c6eca5d2c16..84e103a951002 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -326,6 +326,8 @@ ktime_t ptp_convert_timestamp(const ktime_t *hwtstamp, int vclock_index)
 	u64 ns;
 
 	ns = ktime_to_ns(*hwtstamp);
+	if (!ns)
+		return 0;
 
 	srcu_idx = srcu_read_lock(&vclock_srcu);
 
diff --git a/include/linux/ptp_clock_kernel.h b/include/linux/ptp_clock_kernel.h
index 1ef4e0f9bd2a5..e96e74d8e4bd2 100644
--- a/include/linux/ptp_clock_kernel.h
+++ b/include/linux/ptp_clock_kernel.h
@@ -440,7 +440,7 @@ int ptp_get_vclocks_index(int pclock_index, int **vclock_index);
  * @hwtstamp:     timestamp
  * @vclock_index: phc index of ptp vclock.
  *
- * Returns converted timestamp, or 0 on error.
+ * Returns: converted timestamp, or 0 if @hwtstamp is zero or on error.
  */
 ktime_t ptp_convert_timestamp(const ktime_t *hwtstamp, int vclock_index);
 #else
-- 
2.53.0



