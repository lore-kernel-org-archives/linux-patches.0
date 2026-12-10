Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914441;
	b=JJV0n+uVjwGiE6lzfUWWL4OjVoqJXKn8dxKMYwVpJMm4P5jXekq0BgHEdC2Q1NlO9DQF
	 sICIop/67XmahQH6twi4vsWRT6wtL+UDXuEU6risjO4V2Qlb6Sm/yHCvB+Gg71ajIk8Ph
	 4w+J5lfB3QIh4/imKxtfSc2kqmF8PtyfSxdD//turr2wO4o9cg8HRZ+FKI6fVl78aBFLf
	 SInxku9ms48bIrGLHJIPF34JDxumK7Jlt7vspcNTFJ01u9CDGxkaNa0/vInvVEWbl5IWn
	 UOKOsM/2ghZ0YdZ8SnMuvAMWjR3Lcz2V6veFALWtjFfldWATThbgsjaTME3gNyILikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u3Cn2uSAtZsDKMemm1kqJ4wIdWl7eeXAic79BWcnvqc=;
	b=yFrBxXQ9EJoKAWZI3FR3Flf1g5HFHm/30KAT/dSospymbxBy/C11SxhvMfzq9q1orA/R
	 WxvfzsLVZsn/sWosSZeoD3B1M1OT+s7WwRvXqTV4mE4XJ8OYS5B64fkX0w7yPL2AreufO
	 D4kIys0wMVx1efpR5fwdP+Y0tW/NqmauBEqRTNJ8/HFmr7F0zlfSj4WBXMli8jVCtG5kb
	 210LU8hTEBfAFikfwniVBXKbRxffb/Gb0PngluZSXN4gcZXM0FPKvzuLbylmcS2erjnoK
	 3SsjoQVloh6E/kzFujyBw+TjWKI2/iYhzQwaSRTZor8YadpZMxhuj52AAxKNu13NpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fNc1mIgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FDA606A31A;
	Thu, 10 Dec 2026 14:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fNc1mIgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC501F0092B;
	Thu, 10 Dec 2026 14:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914441;
	bh=u3Cn2uSAtZsDKMemm1kqJ4wIdWl7eeXAic79BWcnvqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fNc1mIghECpSOryg7SNoek6skQ/2curUdWuhP93DSk5vjhBQvHXTC06B905cTmUgF
	 OmZANiH9okMfGAI+M9Cq0d85iCtMGNW8VltvqxRU4wL2GqI8M/QfQO6L0Aa6CzHJHd
	 aQVmlDycvEoZypwfnJHkbRuA6LMLnTpBfYX2EG74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 230/592] iavf: dont unintentionally switch to symmetric RSS hash
Date: Thu, 10 Dec 2026 14:35:01 +0100
Message-ID: <20261210134038.305407068@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 16ba42d2265d2f26ad0402009cd1a63969278fee ]

RXH_XFRM_NO_CHANGE is 0xff, iavf looks at this field to check if
RXH_XFRM_SYM_XOR bit is set, without first checking for the
special NO_CHANGE value.

This causes any ethtool -X invocation without explicitly
specifying input_xfrm to try to enable symmetric-hashing.
On VFs without input_xfrm support, NO_CHANGE would have
returned -EOPNOTSUPP.

NIPA HW tests would catch this but there's no runner testing iavf.
iavf was pointed out by an LLM, fix was compile-tested only.

Fixes: 0dd415d15505 ("net: ethtool: add a NO_CHANGE uAPI for new RXFH's input_xfrm")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Link: https://patch.msgid.link/20261123205600.1794292-3-kuba@kernel.org
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/iavf/iavf_ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
index cf04ffb15a08a..8b1c77d06076b 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_ethtool.c
@@ -1777,7 +1777,8 @@ static int iavf_set_rxfh(struct net_device *netdev,
 	    rxfh->hfunc != ETH_RSS_HASH_TOP)
 		return -EOPNOTSUPP;
 
-	if ((rxfh->input_xfrm & RXH_XFRM_SYM_XOR) &&
+	if (rxfh->input_xfrm != RXH_XFRM_NO_CHANGE &&
+	    (rxfh->input_xfrm & RXH_XFRM_SYM_XOR) &&
 	    adapter->hfunc != VIRTCHNL_RSS_ALG_TOEPLITZ_SYMMETRIC) {
 		if (!ADV_RSS_SUPPORT(adapter))
 			return -EOPNOTSUPP;
-- 
2.53.0



