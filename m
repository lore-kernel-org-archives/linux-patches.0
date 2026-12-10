Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917682;
	b=3hu97I4nsnX8FeZg981EqhJbMHquvcg7eT9OfrXuZUu+5FzaXsTuLD8AdUmviu52S7vR
	 Y0NmXe89xb4uOYC6InySHAVgLHK+Jc7uNXlMT6URyeAVFbdEOT2a9tcwDLuxvoZKqByzp
	 e1WfJzi7pzolPN4XBxiCg2i2xJx9h9oXt0vHl7l4xFjGBiJr/sITc+S5coHHyaNQQxclZ
	 DD2w3pdswOcDMMesPW4icS7+n4ydNfFlwhqEoju4UIcCDvx1OKDt2sXzyR4uaSL2x21s/
	 aKbXPBzAJb6WPKLSYhafW2Wfz5o/hv4YWLh5iiwEf4i5DSQP7/T8GAfF7Cc/xTA3O/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/u0cxFatHH5CHUVBkoUYWO51TQa33R123xf/DRpkuFI=;
	b=OoJJp0x0QKQITT0nYddPH4zvVZ9boYuM2omnSSIEchtTcLf6T4PyxSn+NxVXNxi9C7u8
	 Ld1bhxcvwYE/0/6oq8WATKU9kxCieF9lU56ob2ocNCSFdVnwFZU113Ad11cY79QWd6CZv
	 L9WEiqPiIseL0q8QAh0cK9caJF+dER0c4DyNCaOnbGQT5X8HDt5jTYnH0/dPTZ2zJRCa4
	 yvNFCiaENWidbQLuucZxNHExgVS3xXH5KbDCPEKBY93vSvndvrevxLHTCCRtaRucjI+lJ
	 0GH9X/cMV0aG8F53EEsvRrKRvkDBS7vlHNyNXdwvIQ0qFKog5OZ0sI1+DFHdk6SOW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H8nYzB1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCAD606A325;
	Thu, 10 Dec 2026 15:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H8nYzB1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE911F0092B;
	Thu, 10 Dec 2026 15:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917681;
	bh=/u0cxFatHH5CHUVBkoUYWO51TQa33R123xf/DRpkuFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H8nYzB1z+gPSrGkpp2CFbcfGJlOSmzAfTxQa44kW6elvgSkSHnkggWyh6WaF9bDAS
	 zjBb+xtgZZphNwUoLlU/BCrJU6+l6qcl7O3VnASLJf1PG3mQLIkUU+50h0mP5pzrv8
	 9SXnkGeiV7WyaJHodOtzT8AcKDbOXLSjvibyOGDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 277/443] wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
Date: Thu, 10 Dec 2026 14:38:00 +0100
Message-ID: <20261210134027.474204726@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

[ Upstream commit 9083da9dd3223068237395432323b407012aec1f ]

A malformed mesh A-MSDU subframe with a declared payload length near
65535 bytes can pass validation against a much shorter aggregate.

ieee80211_amsdu_subframe_length() adds the mesh control length to the
declared length in a u16, and ieee80211_is_valid_amsdu() stores the
result in a u16 local. The sum therefore wraps before either walker
compares it with the remaining aggregate length. The decomposer then
splits and delivers the malformed aggregate instead of rejecting it.

Keep the computed length in unsigned int in both the helper and the
validator so oversized subframes cannot wrap.

LLM assistance was used to find the bug and review.

Fixes: 6e4c0d0460bd ("wifi: mac80211: add a workaround for receiving non-standard mesh A-MSDU")
Fixes: fe4a6d2db3ba ("wifi: mac80211: implement support for yet another mesh A-MSDU format")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261028142149.13834-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ sashal: widened the length local in ieee80211_is_valid_amsdu() from u16 to unsigned int inline, since the upstream ieee80211_amsdu_subframe_length() helper doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/wireless/util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/wireless/util.c b/net/wireless/util.c
index ddcc67ca04cd1..0a19fc63b9ab6 100644
--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -788,7 +788,7 @@ bool ieee80211_is_valid_amsdu(struct sk_buff *skb, bool mesh_hdr)
 		    __be16 len;
 		    u8 mesh_flags;
 		} hdr;
-		u16 len;
+		unsigned int len;
 
 		if (sizeof(hdr) > remaining)
 			return false;
-- 
2.53.0



