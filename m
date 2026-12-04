Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386424;
	b=Q8ssJsxQX/hl5UPUZ9r4Nl3eYtuzSVEULoFShqE8v9gvd0fMa5kkbiqzlBx8Cd0pFMol
	 WAZrcqe4hC4kyaNKlbqCYaKmten+CBv+gqPPjBvFjuLbAIjrzja2yIU8HKr///D7Nkn5Y
	 uwD/ksL5Mi4wcQTq5NFZUNA7epHV2fOpejyAIxswaRdICCS6/iLoNvwRhsBDZQkTiGa91
	 W+NdxWfb3N+cSolxtUoT4FWgkR96WW0byOrGDSH3IsvEpBiYxoOdEDcqkG5oqGD9f/xz2
	 oDHqFspbdM/wrM5ZzDa0g/VAgNVvzlIHpdfI11ImVVvw4zBH3819PmCM8k2wE3FiGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qsvOhFic/o/GEmyb5JZ/vySYErBPwPT41WqfohBBhLI=;
	b=FvlIgxTbA53ulNRyFyKMCUf0hOWjWCvSSoq6WI5QGhGW0fMG25Gytuw2l8/MmCwNg/it
	 lOxlwuIBgPCPX3cZu19AtGBOY+uJ9VIK4yR2RpGK12lk6YnKWwBc7MWMl6kqabe9fYeQI
	 WcsrXUscEcSxYYlsgKWMrn1a7Ukopgz7cwWnMJ6tRDhGodDIQfhL8Js4mk2VWKWGyeD0z
	 xNYLtGi2oOIrbIA94YjpRSF9lo+2n+juJv3Pj4SzalEb/OSDtdjgoPgfaDfsyISlMjy+B
	 OS9MXSfc68esy9nWwgyG8gi50itB8PkhR7xWnogAFCIKSXO0oifBDcW1G3jEp6nZn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VKEIopxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E057D606A332;
	Fri,  4 Dec 2026 12:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VKEIopxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562CE1F000C2;
	Fri,  4 Dec 2026 12:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386423;
	bh=qsvOhFic/o/GEmyb5JZ/vySYErBPwPT41WqfohBBhLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VKEIopxTcgafNj4XeeAtNpdAr66yehoOdJ9VThuhAFWCcXf0hs9dj8NHE3YHNqJna
	 GdepkbWJ5E3tFel1XpuvL2L+tfH4Xc8K24oCuAS0AGE3loKnftFPKTp9DqM0axotU5
	 0k/1vLqLZ/MxetPwDnp8/4nZqhq98GovbnU4LfVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heng Qi <hengqi@linux.alibaba.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0956/1167] linux/dim: move useful macros to .h file
Date: Fri,  4 Dec 2026 19:06:23 +0900
Message-ID: <20261204100727.090502708@linuxfoundation.org>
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

From: Heng Qi <hengqi@linux.alibaba.com>

[ Upstream commit 0e942053e4dc42a760f48c1981f3239825430f15 ]

Useful macros will be used effectively elsewhere.
These will be utilized in subsequent patches.

Signed-off-by: Heng Qi <hengqi@linux.alibaba.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20240621101353.107425-2-hengqi@linux.alibaba.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: aa5a537ec43c ("net: bcmgenet: keep DIM from getting stuck after close or suspend")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/dim.h | 7 +++++++
 lib/dim/net_dim.c   | 6 ------
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/include/linux/dim.h b/include/linux/dim.h
index f343bc9aa2ec9..43398f5eade2a 100644
--- a/include/linux/dim.h
+++ b/include/linux/dim.h
@@ -10,6 +10,13 @@
 #include <linux/types.h>
 #include <linux/workqueue.h>
 
+/* Number of DIM profiles and period mode. */
+#define NET_DIM_PARAMS_NUM_PROFILES 5
+#define NET_DIM_DEFAULT_RX_CQ_PKTS_FROM_EQE 256
+#define NET_DIM_DEFAULT_TX_CQ_PKTS_FROM_EQE 128
+#define NET_DIM_DEF_PROFILE_CQE 1
+#define NET_DIM_DEF_PROFILE_EQE 1
+
 /*
  * Number of events between DIM iterations.
  * Causes a moderation of the algorithm run.
diff --git a/lib/dim/net_dim.c b/lib/dim/net_dim.c
index 4e32f7aaac86c..67d5beb34dc31 100644
--- a/lib/dim/net_dim.c
+++ b/lib/dim/net_dim.c
@@ -11,12 +11,6 @@
  *        There are different set of profiles for RX/TX CQs.
  *        Each profile size must be of NET_DIM_PARAMS_NUM_PROFILES
  */
-#define NET_DIM_PARAMS_NUM_PROFILES 5
-#define NET_DIM_DEFAULT_RX_CQ_PKTS_FROM_EQE 256
-#define NET_DIM_DEFAULT_TX_CQ_PKTS_FROM_EQE 128
-#define NET_DIM_DEF_PROFILE_CQE 1
-#define NET_DIM_DEF_PROFILE_EQE 1
-
 #define NET_DIM_RX_EQE_PROFILES { \
 	{.usec = 1,   .pkts = NET_DIM_DEFAULT_RX_CQ_PKTS_FROM_EQE,}, \
 	{.usec = 8,   .pkts = NET_DIM_DEFAULT_RX_CQ_PKTS_FROM_EQE,}, \
-- 
2.53.0



