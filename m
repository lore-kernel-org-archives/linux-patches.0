Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382038;
	b=zKbDPVfDR3RMIQ06hDaw+C67bwVuP8UUGtzQO6zTwwvE8X87duKL+AXGW9N0l24C7xyy
	 I8OIISYcM0UJEe2s35ntQCqNezQYqH9ywU5F6M8s8vz0PUEPG6/Ovn576RO6hZLnqX3yT
	 Wchtt+AAqFf8JOTFN7jiyOeil9wsJlel+i3bUe9AcDl4UxBgu+bqGMkQgn1Avxfc38+Ed
	 90SOYDK2GqZF0V3c7LCT0go2EqmRMCe0lXd9/O4G6jLq0YuCb9HKwFL0qnmffjyeeifga
	 MahiHReLrTYtuIKLOakTS3Qn/oCzaMLs1qDiyYzd4h4ZnWKrXHXqej74qjw6IJEdcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8khiFeKVjb7tS7iTarA48aOzlg753K+9kgBTExI0Xms=;
	b=TAE6ppPuvYtMv3G2IeBXO8PKumSXb2phY6MdVX3bmBvk8fxDyLxAYtZz66k15tcgsswD
	 KliGNUtvggLYiR2mqGhJIhl7OB6L2+om1EwlYjIM+cT5MfaohcWzb+brzbxW6xsJIIVYz
	 vQ8Nksz8PWj/7+rC2cq0fU5lErqswdl/AnBjoTa98lsCl9jTatHjzuQWQAL9r0JzEG34x
	 9YejqM0cuqJxhUcUrgcTIbIiPKKEoMh7txB/wn1Vyu6kPuPS0Qn8uqCmZV+W96RYUAV9w
	 vaTu+XRm/944o1Xv+YIKkJplLy4OCzJsHGBwlih512ZuWAAZGKEdSSeeXn1yoK57rIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D+94At/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE4B606A333;
	Fri,  4 Dec 2026 11:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D+94At/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E581F000C2;
	Fri,  4 Dec 2026 11:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382038;
	bh=8khiFeKVjb7tS7iTarA48aOzlg753K+9kgBTExI0Xms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D+94At/UmkkOaEPNJA25QTlELlADfMhFSOZwcLOlzYFfFp7SdvOwMpZtrVHt7TjkC
	 ZydLNRwwJOI9QDd+lhdTxJp+gcLorHTqv/uAkTSkOKyFX5Cgva4Yp7S47xyDQkpH75
	 jpugjvEhN88o4PScKJFqRhKqJ3gl7KyXyDz48wgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 282/703] net: dsa: b53: clear stale state when creating an ARL entry
Date: Fri,  4 Dec 2026 19:03:01 +0900
Message-ID: <20261204100635.288422210@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit c6f0992ff6c2c138ffb1b64f406a66d42615770b ]

When an ARL lookup does not find the requested MAC and VID, b53_arl_read()
returns the first free bin index but leaves the entry populated with the
last bin examined. The multicast add path then ORs the requested port into
that unrelated entry's forwarding bitmap, potentially forwarding packets
to ports which are not members of the multicast group.

Clear the entry before creating a new one. Also return without writing
anything when deleting an entry which is not present, instead of writing
back stale bin contents. The return value for that case is unchanged (0).

Fixes: 5d65b64a3d97 ("net: dsa: b53: Add support for MDB")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index cfb01839c5710..af66b6b1b2b16 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -2040,9 +2040,13 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
 			addr, vid);
 		return is_valid ? ret : 0;
 	case -ENOENT:
+		if (!is_valid)
+			return 0;
+
 		/* We could not find a matching MAC, so reset to a new entry */
 		dev_dbg(dev->dev, "{%pM,%.4d} not found, using idx: %d\n",
 			addr, vid, idx);
+		memset(&ent, 0, sizeof(ent));
 		break;
 	default:
 		dev_dbg(dev->dev, "{%pM,%.4d} found, using idx: %d\n",
-- 
2.53.0



