Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440399;
	b=z3qK8ZkTKrnx54PD/I1WeKdCxV3gJ7djc7hpCm8T0G8y/u/gtlO7YV3uLMGyYkxf3/Xk
	 8VsI4jRNOpK2kf4qFKPg/AYgIZZ7azs87MgyhNSKmn1VQJ1SkiKiaz2NDUJoP/HWEK5mQ
	 AFF8ZgKnrf5WZY1mw0u0ctm5/bf4rwwK3xqJyVasgm+H142vyaf7AlJldOtYEnaMifvWf
	 AGm24ccUyyrggm+j7b/deasJ9Pnz8FVLxHKHw97Qz04SEVKYT+IJyuta/rzzC3KjdRf0j
	 3PFWCv/tMnkbRaXjlwDW1KM94ohrthGPv6DZLRVS2aHHXbKdivT56948Ma51lZV4T0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EP+ksKt73PtbT6ZO+taoghhPFYGov/fzLC5Ql+faQqM=;
	b=5sQ9kXIhbp8BwAnxhHfQd+GvgVNxZyETCJqSyN5Fk79fMtHuD1MbDusTBTT5i11kH2d7
	 2RztpIShMCaOnYR1Fic/9a8aCzcvE1XEai3sQYLVvSaxGPaPxulSWwFK7xEYNOa2prgq5
	 BL9onihBX16ZHAnzbbWS3DRPWIeTwMQbECMJKjIioyxFDblc8i8R7ehstz+A+c9Ydb19T
	 EdxILWkw4L7MXCiSWO0zZUyu2AOIXXIJdSdPx/DPsj4ryd9aIMuOOie/RrpZnYbz8XWYH
	 pUlxwx14ldipsnZXGiOR4HRMGaHHuOvdmWVDijY/nfS6bVuFQU9arOJ75rlNJxTsA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ya0Z+NYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF71606A331;
	Wed, 16 Dec 2026 16:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ya0Z+NYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A55A1F01565;
	Wed, 16 Dec 2026 16:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440398;
	bh=EP+ksKt73PtbT6ZO+taoghhPFYGov/fzLC5Ql+faQqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ya0Z+NYrTS2NpAOmQPMvZ2dxJdjj+fTxsjopnwPfkjh7BTmOj2On3eA/gm3YVMJ7/
	 wUqkyqUUeIdvxXhKioacn9C77o308LsVOH86GrtfROI9QdudivdkPDivW2FeUIn2Na
	 7s5sjzPDXOFhW6/2bT63A+iguBRvVzzeUGg9Tu14=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 052/747] wifi: cfg80211: restore netns_immutable on failures
Date: Wed, 16 Dec 2026 15:42:02 +0100
Message-ID: <20261216145306.970693675@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit eeee52cfd1d639774c9812e8890631404a057dd2 ]

Switching a wiphy's netns has to clear netns_immutable before moving
interfaces, but then if any of the interfaces fails to move, it gets
netns_immutable cleared forever. Then userspace can move it by itself,
breaking the assumption that they all move together.

Fix the order here and always reset netns_immutable after attempting
the move.

Assisted-by: LLM
Fixes: 463d018323851 ("cfg80211: make aware of net namespaces")
Link: https://patch.msgid.link/20260904170220.7ea88157dcbc.Id868585a790be8b9ece9b39b0db464a5963faaf3@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/wireless/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/wireless/core.c b/net/wireless/core.c
index a0c0de4948428..6fc5427704d37 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -167,9 +167,9 @@ int cfg80211_switch_netns(struct cfg80211_registered_device *rdev,
 			continue;
 		wdev->netdev->netns_immutable = false;
 		err = dev_change_net_namespace(wdev->netdev, net, "wlan%d");
+		wdev->netdev->netns_immutable = true;
 		if (err)
 			break;
-		wdev->netdev->netns_immutable = true;
 	}
 
 	if (err) {
-- 
2.53.0



