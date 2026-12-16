Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436232;
	b=3Twk5bfpAt47Fcins0w7PUu2K8xfwKQi2XmQVi/6EVqFigflmOY0mN7zRyr30yk/ao4b
	 mX2hxEoMP8Tfsom5WZ5r0dlKvV7fclSxNxEj0V2GTCpYmKzndo/5WrHB/rAAcM6+mXuvc
	 O8imy/DbMY4Dwi4w4VIfZVfgHj6cycgXwHjsQDCdtMqHdV7IbyAFoKcM9RVqK2HRlrzp9
	 fyfx9P0Iv/z+Da7v4NQgAE3Sp89MWOZ2hwJ6qOyI9h5Bhsr6PEJNbZOFkcCF2lj+OmyUF
	 LjtNkKzmkxSn4350LDDJfGiLgruO2Rj2nJWJA/1PeOJS4+q/VdZ1oZkc3KtOOEUB/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2oZ5J+GWU6dd3LKhO6NqI1jLS9WppW85GyqDEL24PU0=;
	b=zJP4Oz2i3ruOj4ifyMGqV3hf8OhRQ8ieLG2TE8+801H3gZCkKSpcmHYH4ELZxfIMlUUA
	 sdZS7ol2n2HIAHrLY1rD7QZgBe3oelwYYd+zLMThmm5j5TWT2AYQvz2u12WxNAJPhD/Nv
	 1Hi0ruyLiDutiCRCX+gZv6cnS4UWds4/Ud4gPF7QaZ3CsFd2C+YoreanNc7KXaXW5fBXX
	 XKPa+RbDScW+/S0dUherE5ccwmeo5XaNZ2EI+ikczIoVFmg9E/Y6xwuMpSQ4uuzLfx2pr
	 SOa2eXF/68ZIM2NTjtuIe31ZywQkKYXS2jYgwJCa6YBoiiVsnUHKNCHuLEOY3XpBG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Jy/+Ia3Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4CF60A2604;
	Wed, 16 Dec 2026 15:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jy/+Ia3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908751F01567;
	Wed, 16 Dec 2026 15:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436232;
	bh=2oZ5J+GWU6dd3LKhO6NqI1jLS9WppW85GyqDEL24PU0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jy/+Ia3Zo/2cSKKsTpSDxZk4t85YH/g7hAR7UAu0bBlpR9TaE1T/9R40lOVE0azkH
	 lSF2Uz/Y1Q1Ab+7f6XvW7Tw42FmrDH1PfV2Rd7gIVSK90tCd8KyDAFWmyWlUcyeJks
	 6JQ/kfK3dK++hgSgnRl1wwYKAgHzCKCNKB1SQfAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guohongyu <guohongyu@cmss.chinamobile.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0980/1124] wifi: nxpwifi: validate tid in the RX reorder-table lookup
Date: Wed, 16 Dec 2026 15:52:01 +0100
Message-ID: <20261216145407.350677238@linuxfoundation.org>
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

From: guohongyu <guohongyu@cmss.chinamobile.com>

commit 50c68a1b51426e00c6b27cb2361947708287f85a upstream.

The RX reorder code uses the tid passed by its callers to index the
MAX_NUM_TID-sized rx_reorder_tbl_ptr[] and rx_reorder_tbl_lock[]
arrays.  Several callers take the tid from a received frame or from a
firmware event and never validate it, so a tid >= MAX_NUM_TID accesses
the arrays out of bounds.

Validate tid in nxpwifi_11n_get_rx_reorder_tbl() itself, so that every
caller is covered.  Also validate it at the entry of
nxpwifi_11n_create_rx_reorder_tbl(): when the lookup returns NULL, the
create path adds a new entry to the tid-indexed rx_reorder_tbl_ptr[]
list, which the lookup check cannot cover.

In nxpwifi_11n_rx_reorder_pkt(), the out-of-window drop check bounds
seq_num by TWOPOW11 rather than by win_size.  The window advance that
follows keeps the computed pkt_index within win_size, but it does not
trigger when win_size == 1, so pkt_index can still run past the
win_size-sized tbl->rx_reorder_ptr[] flex array.  Bound pkt_index by
win_size before the array access.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: guohongyu <guohongyu@cmss.chinamobile.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c
+++ b/drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c
@@ -182,6 +182,9 @@ nxpwifi_11n_get_rx_reorder_tbl(struct nx
 {
 	struct nxpwifi_rx_reorder_tbl *tbl, *found = NULL;
 
+	if (tid >= MAX_NUM_TID)
+		return NULL;
+
 	guard(rcu)();
 
 	list_for_each_entry_rcu(tbl, &priv->rx_reorder_tbl_ptr[tid], list) {
@@ -266,6 +269,9 @@ nxpwifi_11n_create_rx_reorder_tbl(struct
 	u16 last_seq = 0;
 	struct nxpwifi_sta_node *node;
 
+	if (tid >= MAX_NUM_TID)
+		return;
+
 	/* Existing TID/TA: flush and move window to SSN. */
 	tbl = nxpwifi_11n_get_rx_reorder_tbl(priv, tid, ta);
 	if (tbl) {
@@ -492,6 +498,11 @@ int nxpwifi_11n_rx_reorder_pkt(struct nx
 		else
 			pkt_index = (seq_num + MAX_TID_VALUE) - start_win;
 
+		if (pkt_index >= tbl->win_size) {
+			ret = -EINVAL;
+			goto done;
+		}
+
 		if (tbl->rx_reorder_ptr[pkt_index]) {
 			ret = -EINVAL;
 			goto done;


