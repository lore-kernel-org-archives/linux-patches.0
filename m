Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914926;
	b=xyOD+8ie+aJiBXFK0Ni2y00exDMUa7WqUTRgEY6/hfYIl42A0OqOGECnmAm6WyLtifPk
	 f/GnXeqQ2QEKaFCRGSy+/vmE2TG657V70P/hvMNb9kkRQijeQfAMjQv9ZtqEFVNyxpeHP
	 Hbpyr8q7rAY7jy7O4a1wb4MTB2kEs/n/spCnPfBiWyGBg3WjaAVaeq/09AvHG6pk5Ipam
	 0DRFCwT3iNOIqnjawBwvv5EcWoZcc94SoLYv3iICvAUw/0UIW32kk7SnN/yPRJH2wF1YI
	 Qmj5Cs2eOWrC5rEAbprR9TR5v6cM5t01XpRvy50NTO1RCnEgSOMsX+SIZMHjN83Nk3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nuhlkWZeuoIJiQGECa6QedhrbYz+b/pOKlPIUwtUIR0=;
	b=XaKRuARnAYfIPKfCVPNPhhGtSvtoiudeEK+4Cs6NfSnTq/K6XMov5b+3iY1ZMyMDYsWl
	 KGut1XznWqjknc6vWHImZQ3BzAUMla26yIRwgd7G4XOu9tNzkAy7gv/ZTorqMh8uJG6sf
	 CQT2VbjyK/Wi5CLWO/3DU2Jg4D5D64KguxzvcGjuHZQfPZeEh9JGMjbp6+ZkYwP6y+rLC
	 wVnWtxI+rlM94eJI0kQK+vFn+NMeVS+y1sIf6Iu/kDCFRwXrCGOVR7hw70gBo0TZPoUA2
	 9bzBundAwqvkBhXxj+DMsf62fzjc+DQd3B+FvnJbGx/lEfgJu/bN/HRzPUdEywTGcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aG4dfogp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48852606A32E;
	Thu, 10 Dec 2026 15:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aG4dfogp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D21F1F0092B;
	Thu, 10 Dec 2026 15:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914926;
	bh=nuhlkWZeuoIJiQGECa6QedhrbYz+b/pOKlPIUwtUIR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aG4dfogpjKZ7RaI39Rg+MARbWYA2/UaOicFZkBqE3nn565R4BahgNWfRV0BPROdfJ
	 syL4YBGxcGF+KsBg6DrZuQpc75IUtM198dB+wge8S6eQHP+L2HUN+g8DhmweZgNUXq
	 y1AmD8iSKgT1IhzGhA7V4pbk3Ekmm9GFmwJich5o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 442/592] net: dsa: b53: b53_arl_read{,25}(): use the entry for comparision
Date: Thu, 10 Dec 2026 14:38:33 +0100
Message-ID: <20261210134043.462209252@linuxfoundation.org>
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

From: Jonas Gorski <jonas.gorski@gmail.com>

[ Upstream commit a6e4fd38bf2f2e2363b61c27f4e6c49b14e4bb07 ]

Align the b53_arl_read{,25}() functions by consistently using the
parsed arl entry instead of parsing the raw registers again.

Signed-off-by: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20251107080749.26936-2-jonas.gorski@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>

Use the decoded ARL entry for the validity, MAC and VLAN comparisons
in b53_arl_read(). Keep the VLAN mask because the decoder also copies
the upper four register bits into the VID field.

Drop the redundant fwd_entry reset on a lookup miss. The encoder
assigns the forwarding word from the entry before the register write.

Stable-dep-of: c6f0992ff6c2 ("net: dsa: b53: clear stale state when creating an ARL entry")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 12b8d4e98819f..18f13b739237d 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1852,7 +1852,7 @@ static int b53_arl_rw_op(struct b53_device *dev, unsigned int op)
 	return b53_arl_op_wait(dev);
 }
 
-static int b53_arl_read(struct b53_device *dev, u64 mac,
+static int b53_arl_read(struct b53_device *dev, const u8 *mac,
 			u16 vid, struct b53_arl_entry *ent, u8 *idx)
 {
 	DECLARE_BITMAP(free_bins, B53_ARLTBL_MAX_BIN_ENTRIES);
@@ -1876,14 +1876,13 @@ static int b53_arl_read(struct b53_device *dev, u64 mac,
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
@@ -1914,7 +1913,7 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 	if (ret)
 		return ret;
 
-	ret = b53_arl_read(dev, mac, vid, &ent, &idx);
+	ret = b53_arl_read(dev, addr, vid, &ent, &idx);
 
 	/* If this is a read, just finish now */
 	if (op)
@@ -1931,7 +1930,6 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
-		fwd_entry = 0;
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



