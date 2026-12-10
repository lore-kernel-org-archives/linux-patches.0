Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914591;
	b=gjj8ImWu9ZqqH7RRrUyIATBnhq9HjqK7C1xUqL7IlIe8NzCgCG+wqiAgN4kTet8siY+d
	 Zojcml1jTVSF9VNuonFZWUt8DDwlZBMqmymv23QH5XX/NSBWdMO8ego2NiCkVjNDVxwc+
	 pUC261V6Se/xVhuqLFedwa4NlRQo4UiYCuWQrNrJd+jMk+1paNZv2rLE02kZ81raoCUG1
	 lCDbVCrQz+SHopZ/S5C+cnVi2DHrlU+MNPMQ4Jxi4KKIPEJ3hGJ6R366MI4vgxZGov8Q1
	 kDtO7/NJxSfBaa3uCEA11gjb7f1rU+PB5Wz60E46iPYApmPh6/3XPMpFJY2jBqJf6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IhtiU4+seFNbZ/+r3oh+lXd+9JiNrq0xOtyEZ4m1T88=;
	b=PCX7RZJz2sL2gm+3vRU3yefGgsgJd2JuxBH3iobvds/Vl3XZckEkdAk5ZVqMtgqDi7XT
	 oGhRvqag8mx2hfpc/7vUhaeCDpe7IQkxktpu17D7ShsKm3HYmgqzX7lwbaCaI05ngvncs
	 BObsYEUOPp9I3P6BNPnDPoIa0s24nhstlMjua4bYLUSH74q7n4IesLkU+ZLBob1CXhet1
	 wJ1lJ7u3LzXDh9x5NJL0uNYUGh4Gljg95ZqfHgct8nZH1qmkMXp3+akrgPePrp+aXyAvw
	 5zE6IbwDks9OC+YicrVuNLpNjAjMTdynwEUkIX0AOHCQXYKrROu/ZKI99jQsGkgi0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PZTKI6cU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4117C606A31A;
	Thu, 10 Dec 2026 14:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PZTKI6cU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467961F00A10;
	Thu, 10 Dec 2026 14:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914590;
	bh=IhtiU4+seFNbZ/+r3oh+lXd+9JiNrq0xOtyEZ4m1T88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZTKI6cUXLWTcvXKbrE2HjGIFuPvOAJQ1EUgIKNQvtf8FmGh1acoFEN28vTEE/AGD
	 s+3RbuKP2rHWAPQ8956uxTrqJPb/S/Q+wfSFmVzewrFNxRdT7V2fMwF4vqNQ8P08PS
	 cS+JvUs91FCAuECwhIvNE/B7LHS3rouTF8obwrH8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	James Hilliard <james.hilliard1@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 323/592] ptp: vclock: preserve missing hardware timestamps
Date: Thu, 10 Dec 2026 14:36:34 +0100
Message-ID: <20261210134040.607671152@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Applied unchanged except the kernel-doc return line in ptp_clock_kernel.h, which keeps this tree's colon-less "Returns" wording while adding the zero-timestamp clause. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ptp/ptp_vclock.c         | 2 ++
 include/linux/ptp_clock_kernel.h | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index c047a1222ea43..a9f846bba62dc 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -326,6 +326,8 @@ ktime_t ptp_convert_timestamp(const ktime_t *hwtstamp, int vclock_index)
 	u64 ns;
 
 	ns = ktime_to_ns(*hwtstamp);
+	if (!ns)
+		return 0;
 
 	srcu_idx = srcu_read_lock(&vclock_srcu);
 
diff --git a/include/linux/ptp_clock_kernel.h b/include/linux/ptp_clock_kernel.h
index c892d22ce0a7b..9bb43029bad36 100644
--- a/include/linux/ptp_clock_kernel.h
+++ b/include/linux/ptp_clock_kernel.h
@@ -445,7 +445,7 @@ int ptp_get_vclocks_index(int pclock_index, int **vclock_index);
  * @hwtstamp:     timestamp
  * @vclock_index: phc index of ptp vclock.
  *
- * Returns converted timestamp, or 0 on error.
+ * Returns converted timestamp, or 0 if @hwtstamp is zero or on error.
  */
 ktime_t ptp_convert_timestamp(const ktime_t *hwtstamp, int vclock_index);
 #else
-- 
2.53.0



