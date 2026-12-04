Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384664;
	b=fj76Snk7IvIRfS7nKC+lKCEthK25OeW/CHQM7r839145GdUqIG/+bmVCDdP+KwE1Zk0V
	 MYkcJXIxjyQ7Y2B7rtajifht9ZwknoeWX7/tBRW74oOxm5CpDfN1RZw8fInIreTlHmuSl
	 tCuVbzjzDliXlVfkysf/v/LGHJib/WaID4U5PwWHSVC3hpoXKTFpVXtf+z1yoGC2UfxaU
	 MpHU2/8gl6aT6Ly6p8EOIOJ/ROnlLCA3OCsOVqMgjBk5HYcXfGRLjKTe0MyfCRajIZnS8
	 Kd5meafW8iJq0YdmstkncRYqFwugLU+87jOU9Wl6x1oILQd+w3aMPV5B+ZxF1M0mDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNWbeKyUf7fDRuYb33knypU6sT0UP8PPbmjSrVH3wKs=;
	b=107q++/oTuhywRxeLLFNFfqd+WNprZ3b+5TTPieZq0Yy5rXlYRgyg07Ars9yVc9h71QZ
	 LqUPJ45rRKNMgDU88iTvRPaynK5y6TlbNXbQ47kfVtXK0YUqT/0+HkXSdKkSs+57fl5Aq
	 7Abc95NeCuUO8VcVavBaN3ehpFiOlwKIRLpGlGRc5jilMaXKINkjHYLSehOOG8FgpB6IT
	 L3sIw1jQFqNRSpapnQUhOtZ4/XYTMkHIhFLe1McE7itRg7uTBNcnv4C68b2gvRJ8RuRmc
	 iHMYHSU+AsshVV3HQMWlfGrRyePGycM6R9P4mUKUylR33SYOW5KJ/Ka2srtd/QyBlZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S+s1E4VV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7B0606A322;
	Fri,  4 Dec 2026 11:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S+s1E4VV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35501F000C2;
	Fri,  4 Dec 2026 11:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384664;
	bh=oNWbeKyUf7fDRuYb33knypU6sT0UP8PPbmjSrVH3wKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S+s1E4VVLXZ3rFrLIMNYXMDipBmB7mhFfD3PfF+F66tN8CPh7nUIZN8a6rgFtl0gb
	 ZbbTC064yjreRECYxv+uEpvucGO6djqDy8qXyZWZeHjkfoPGBf0mfM2wtZMtScgBJd
	 rbcrU2Jt94iplNNj3FxsFWqvw0aQrXA+tN0g9UIY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Pepper <cochcoder@proton.me>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0201/1167] Bluetooth: reject invalid LE supervision timeout relationships
Date: Fri,  4 Dec 2026 18:53:48 +0900
Message-ID: <20261204100707.301930485@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kyle Pepper <cochcoder@proton.me>

[ Upstream commit c1d50a71cdee90a0c68b7a67221d8aae96d14a0c ]

The LE parameter validator calculates an unsigned maximum latency by
subtracting one from a truncated quotient. If the quotient is zero,
this wraps and accepts invalid parameters. Exact quotient boundaries
also accept equality where the supervision timeout must be greater.

Compare the products directly after checking the field bounds. The
validated interval and latency limits keep the products within int.
This enforces the strict timeout relationship without division or
unsigned subtraction.

Sashiko identified the underflow while reviewing the soft interval
preference RFC. The bug is already present in its unpatched base; keep
this common-validator fix independent of that preference policy.

Fixes: 8757825b128e ("Bluetooth: hci_check_conn_params() check proper range")
Assisted-by: LLM
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci_core.h | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 9599656b33b11..3d44f6bc6b3f3 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2149,8 +2149,6 @@ static inline struct smp_irk *hci_get_irk(struct hci_dev *hdev,
 static inline int hci_check_conn_params(u16 min, u16 max, u16 latency,
 					u16 to_multiplier)
 {
-	u16 max_latency;
-
 	if (min > max) {
 		BT_WARN("min %d > max %d", min, max);
 		return -EINVAL;
@@ -2176,19 +2174,14 @@ static inline int hci_check_conn_params(u16 min, u16 max, u16 latency,
 		return -EINVAL;
 	}
 
-	if (max >= to_multiplier * 8) {
-		BT_WARN("max %d >= to_multiplier %d * 8", max, to_multiplier);
-		return -EINVAL;
-	}
-
-	max_latency = (to_multiplier * 4 / max) - 1;
 	if (latency > 499) {
 		BT_WARN("latency %d > 499", latency);
 		return -EINVAL;
 	}
 
-	if (latency > max_latency) {
-		BT_WARN("latency %d > max_latency %d", latency, max_latency);
+	if ((latency + 1) * max >= to_multiplier * 4) {
+		BT_WARN("latency %d, max %d and timeout %d are incompatible",
+			latency, max, to_multiplier);
 		return -EINVAL;
 	}
 
-- 
2.53.0



