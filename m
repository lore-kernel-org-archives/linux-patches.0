Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917357;
	b=vKmQby3XV9n2nReX2LCvPQaIOzbaURUPUDfVb1lV4iFBP2LARFN+ZCWrYAQomUhYTnYf
	 DjEsmTsllPeOuGQv0zvKjt/nq/Ju5u3RDl2VxBRAHDpT/lJQmky17p+4NK/2pNB3B8INE
	 y7bOOUgih4CKeIsuK+Ucbq0AZZwLaa82pBB/WEIUUkEvtb+NryKEDynnXx0sbp/hwkADY
	 qIQuzevRCSrX0XwQDdx1TkrsDgYnHluYCrjzlB5avwMugNCfwpXfBkEctGLYf5PTuC6tY
	 bdT56B3BGb9IqGFIq04PccckI7ZkpDC9ypBU3+n2IDR5LvUQWdONuOtHRcpUtfFcBsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=umhnJuKOhhDeJF0dDKJa7TJaJmau7aMgzBm9Rq3XvcQ=;
	b=wRviC94puH0thJQnyktJldFkzfj8fiN81Vg/wJnVG1oh3cJnDaxwzfN7Txl6+wnyDu25
	 zXHjaYzQVVVx+2f8QEJ2h2Q0mf8iEoDkVknR7gBgOzLYM75xRJck+HSo2Atay1eRdRSbO
	 +iKy95J/v3ltxr4YxmKDchxMBmlfpmdef8FsG+zu6lrdetSY7DGkLaBBFjG+h3dr4FB5V
	 VPT4nNr2YC2u22Ask5ZTr+988+3JmcWglw8DGO/woSg/HEkmVideBDuE6QEZfVEELsEEj
	 d137+/Jh/hvRe3ckJwt6IX2hR5XuwaBtr2eb34PnrkKBTKklHT91/afR4KN3nbYbxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfKY9zww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4763D606A31A;
	Thu, 10 Dec 2026 15:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NfKY9zww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFF81F0092B;
	Thu, 10 Dec 2026 15:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917357;
	bh=umhnJuKOhhDeJF0dDKJa7TJaJmau7aMgzBm9Rq3XvcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NfKY9zwwYnRzBnhzfvmMiPc93NScwZU5Xc75qIL1D0QcLCOZdaT3iDeCHaZIYTStF
	 HIGl91N1cazXz45IoJSszXx3Bi7Q6WCq5uYtuqZGlt1HLyOHOXRckCnLy6oijJrUwh
	 AvBT4MLpp2i36nwQP4bRYyhwDIsUcyqJUTcw0KA0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	James Hilliard <james.hilliard1@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 202/443] ptp: vclock: preserve missing hardware timestamps
Date: Thu, 10 Dec 2026 14:36:45 +0100
Message-ID: <20261210134025.501351231@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Adjusted the kerneldoc comment hunk in ptp_clock_kernel.h for a context mismatch (missing colon after "Returns"); the code hunk is unchanged. ]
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
index 92b44161408ef..d0bce2fa92cd8 100644
--- a/include/linux/ptp_clock_kernel.h
+++ b/include/linux/ptp_clock_kernel.h
@@ -387,7 +387,7 @@ int ptp_get_vclocks_index(int pclock_index, int **vclock_index);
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



