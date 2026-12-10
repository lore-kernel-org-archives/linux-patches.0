Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916409;
	b=b1RRYmZyaT1kvRJ11vRRbmGAqO1yAHwg2ebcNdmHKTPjbWLJk9IG7n75MHzxxBNjH33L
	 F6C608fbaZLlmnlrEktb1U4EHYwosZTHnmhcp0p5hUwVnBLsH8CoJhmMiL9Z6cPJHFdjo
	 TaR36OgYwNDRqxz5apuaD8HTyCQVdQ/6WwdxJbGLTFy1EKLgr2YpVekzM5gRlNyyqoqV1
	 EVvh0tNzCkyYelJsiv3LtJw2xfwx6RcCJwJUSg4oerOat3dfzYmCB7zn5nEvlSQZOqN+n
	 oAVJTja6tOeo8zMWOVEu2YN1RsquX33mwx8IgffpeH/eFj/1DVYozXiQ1STt/B6gECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=94U746DQXLrbYF9i7dxmJ7zTb+02GVk0l32W6i5UON0=;
	b=qB4okgt2akCMnI36V8RTaC+DG8T303hnawFeXpJwR55w1EtdKAbW8zmSUVBdFikSQ366
	 bMrgjt5B58qj6jmgESUc4UoV/D2vzy8Nl0o97klqb9DkZ1ffQ53jHd9sTVtjeEjQ8Nu1w
	 +K5A/2X6PvYdu4KRlm50/p2yTbJVYvGH0vz0ZzlRJL44HBQo55CSSswIcgEc8lwHRr4sM
	 6Pr6mdNCFQW+3Dddh6DmML6xR986CBwXAJ5WDtRIPJbRVjWSWJ9kIi0Zff78qbAPVpXOK
	 HR8QEWXygu9KxGr06gG1dRh5zaJ1QdsfyNIZzaBAKpfrbRaoIJd+yqVREhPeTLT0k5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1MMo3Nqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9CE606A31A;
	Thu, 10 Dec 2026 15:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1MMo3Nqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095011F0092B;
	Thu, 10 Dec 2026 15:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916408;
	bh=94U746DQXLrbYF9i7dxmJ7zTb+02GVk0l32W6i5UON0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1MMo3Nqk+qK82WpQBOKQU7J0RBUD0QEXg3BAhuq2WizYxGK28k3M6uoEVbcXDFeFN
	 nqgesRXKkaz4TAXfCycvahVqvbrApYgcgSkz3QiUDkjfP8r5v1AzEE2IJjvew6h2BQ
	 9LiU6BM2uZ+2Ii5CjJpNGB7BbYU24V4+wvj/onsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 366/502] net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision
Date: Thu, 10 Dec 2026 14:38:34 +0100
Message-ID: <20261210134032.867013333@linuxfoundation.org>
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

From: Jonas Gorski <jonas.gorski@gmail.com>

[ Upstream commit a6e4fd38bf2f2e2363b61c27f4e6c49b14e4bb07 ]

Align the b53_arl_read{,25}() functions by consistently using the
parsed arl entry instead of parsing the raw registers again.

Signed-off-by: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20251107080749.26936-2-jonas.gorski@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

Use the decoded ARL entry to test validity and match the MAC and VLAN in
b53_arl_read(). Keep the 12-bit VLAN mask because the decoder copies all
16 upper register bits into the entry. Only the common reader is present
here.

Drop the redundant clear of fwd_entry after a lookup miss.
b53_arl_from_entry() overwrites it before the hardware write. This leaves
the miss path ready for the follow-up fix to clear the decoded entry.

Stable-dep-of: c6f0992ff6c2 ("net: dsa: b53: clear stale state when creating an ARL entry")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 0a9fed7717590..1bf57aebc7e5c 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1726,7 +1726,7 @@ static int b53_arl_rw_op(struct b53_device *dev, unsigned int op)
 	return b53_arl_op_wait(dev);
 }
 
-static int b53_arl_read(struct b53_device *dev, u64 mac,
+static int b53_arl_read(struct b53_device *dev, const u8 *mac,
 			u16 vid, struct b53_arl_entry *ent, u8 *idx)
 {
 	DECLARE_BITMAP(free_bins, B53_ARLTBL_MAX_BIN_ENTRIES);
@@ -1750,14 +1750,13 @@ static int b53_arl_read(struct b53_device *dev, u64 mac,
 			   B53_ARLTBL_DATA_ENTRY(i), &fwd_entry);
 		b53_arl_to_entry(ent, mac_vid, fwd_entry);
 
-		if (!(fwd_entry & ARLTBL_VALID)) {
+		if (!ent->is_valid) {
 			set_bit(i, free_bins);
 			continue;
 		}
-		if ((mac_vid & ARLTBL_MAC_MASK) != mac)
+		if (!ether_addr_equal(ent->mac, mac))
 			continue;
-		if (dev->vlan_enabled &&
-		    ((mac_vid >> ARLTBL_VID_S) & ARLTBL_VID_MASK) != vid)
+		if (dev->vlan_enabled && (ent->vid & ARLTBL_VID_MASK) != vid)
 			continue;
 		*idx = i;
 		return 0;
@@ -1788,7 +1787,7 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 	if (ret)
 		return ret;
 
-	ret = b53_arl_read(dev, mac, vid, &ent, &idx);
+	ret = b53_arl_read(dev, addr, vid, &ent, &idx);
 
 	/* If this is a read, just finish now */
 	if (op)
@@ -1805,7 +1804,6 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
-		fwd_entry = 0;
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



