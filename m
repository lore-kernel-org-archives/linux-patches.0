Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915918;
	b=N7pyOA87VMnEPMvy4id5FRixn5a78uzFni+GWjydlL9XmSFfyzVI2nS28Pe9Ai+LqC4G
	 1WMmZTfdXHfO0EjUfy34uCt+RZvQRT9ZppDuc0FLMqQRfN1l23J7fkc/tMbj+HbhYUEEG
	 k/C8jLTWir1e2p5rwGhYbNyD4aeUlMXJU9wyDw2xnQEo+zSxY/PGil539IuSJ11Zb/CNj
	 WUZpEVYw/Iir4JaIuToS8utDCtRn6TcIlfAJ8XrRMl3wPC8+ugoeueIisFECCoIHjpKP3
	 ILLH24Lz9o8BWbvXJc/PVu4X7R8+Yrvl7amISU18OH3xSlmhajd/pb6CNCSATVQCiWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nIjERgmzzuFQz1b7XYwAqzvXK/hlXtMgJc0TvNHg7do=;
	b=LlPGhggulB1ZjdIhdsHk8PvGeh4BufY7haKth7XNEaSuaaVoih6iwVn6FujvkbtRuHaR
	 BRJX4oUD0MmbaLJxDn91SX7ktnZpextm5NxCdOP9kYKQv2csOdTnF1HPobXn1+XQNgukC
	 y56IOJzynbVABRY0LUMevrJ5tDDD6hqCj6UGmA2v1gdzvxjyDcxKucJxvNq+fTImzMg8o
	 L657kYjKiCw4wVRREVqjePOkka8IQlf26gvlK/7JBHLiydpRIy9FGw90KJJVDkLvzmgIt
	 KQ3powreZl8TvK8TyBds0wVlU5b60ApEqU1JwSMXeM6I4SG4rO5dhuZRobNwQXRLFhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YTP7FJMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943C5606A31D;
	Thu, 10 Dec 2026 15:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YTP7FJMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA35B1F0092B;
	Thu, 10 Dec 2026 15:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915918;
	bh=nIjERgmzzuFQz1b7XYwAqzvXK/hlXtMgJc0TvNHg7do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YTP7FJMU4nLKn/ueBuLqI+Fl09E/jDmL33ANzLdyhj4IXn2xMe7c4Vgx5vZAMS7Om
	 yjunxfRiO8BJjKwfqfuMUaKRQeo6pLDJxLv8oKqx7GC6iE1+6SJM1zmchf7xhhRNkZ
	 XEZRb057TjH/w0fdALxevmj8maeywYKggVD3AgBY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hannes Reinecke <hare@kernel.org>,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 200/502] nvme-auth: validate DH value length when reusing a group
Date: Thu, 10 Dec 2026 14:35:48 +0100
Message-ID: <20261210134028.517924087@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit 5cce12122887aec39b5b9d289cd058c8c5ca2d16 ]

When a DH-HMAC-CHAP challenge names the DH group that's already in use,
nvme_auth_process_dhchap_challenge() skips the DH value length checks.
A challenge with an empty DH value for a non-NULL group, or with a DH
value for the NULL group, then returns 0, even though the same
challenge for a new group is rejected.

Run the same two checks before reusing the group.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: b61775d185a3 ("nvme-auth: Diffie-Hellman key exchange support")
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/auth.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 03d05a71e6616..919aa6fedbaa0 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -228,6 +228,19 @@ static int nvme_auth_process_dhchap_challenge(struct nvme_ctrl *ctrl,
 
 	if (chap->dhgroup_id == data->dhgid &&
 	    (data->dhgid == NVME_AUTH_DHGROUP_NULL || chap->dh_tfm)) {
+		if (data->dhgid != NVME_AUTH_DHGROUP_NULL && !dhvlen) {
+			dev_warn(ctrl->device, "qid %d: empty DH value\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
+			return -EPROTO;
+		}
+		if (data->dhgid == NVME_AUTH_DHGROUP_NULL && dhvlen) {
+			dev_warn(ctrl->device,
+				 "qid %d: invalid DH value for NULL DH\n",
+				 chap->qid);
+			chap->status = NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
+			return -EPROTO;
+		}
 		dev_dbg(ctrl->device,
 			"qid %d: reuse existing DH group %s\n",
 			chap->qid, gid_name);
-- 
2.53.0



