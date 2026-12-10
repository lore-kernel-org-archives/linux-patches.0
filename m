Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916411;
	b=OGus/3vRlzRUROldP7hYJg2SUdMv9ZOkJnCjT38hLewXdlu1QgWjbMT19PNP1CfqnfLY
	 tVeVOGUWcA52vt7G9NNW/qApUek43zIVp3ImOVNBR41vJtndp2UnYFM9IfyGc0+eiE5DG
	 2wBz2wz/kgnwcqUVxPCIyoVGTo1y8cl/T6rmUCXf8iwW2SlyVsG2WzUEjzVaZJdHzoYBW
	 AmDH/JCf3Oxek0A0vVBSDi3jtRG79zzJ/VeW+3d8ACSHGsJ/e7Cby5I/YplqkNJ2XHnwu
	 e8doqDZwUFLOFsGQleMQamXFuUhPBvUjqLEDBOFuEv06HTHo0EAcrPGzhowwL7AyjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUSLEy7NX0depC2xUJjKRm0Bc95oUKfo4sgDOKg4uNI=;
	b=ZwhrYGV8uul3gUQ7SRL87WHoFWw998EkgXMTOVor1W5Yc4EA+tDucqxgrMqJEklc9u+7
	 89otSf/UXzeRlOzz8WQuC5aj9EroGuYZvxbrEliehhwAEVj1G+hAnnmjNgxilIqgVKJ71
	 9yC8vwzjKk25Vsqu9zsF3EasSUL07yMyV9KymxRIGF+p9hpsxDO00O9TJhDWR9SLvEQux
	 DQf0z+FHb0VWX/NEjKeAscy9aqcWq+e8mavnkKF4dEVIc+5kcppIkMijeFA3RYMgyTWM3
	 N57+TpTv6yDmbCn3eMsczbgkmC2tfwI88PLE7YX2LMZse7tjNeZdsz1wJlb5kaioc7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hTkqHZy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9D606A31A;
	Thu, 10 Dec 2026 15:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hTkqHZy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8381F00936;
	Thu, 10 Dec 2026 15:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916411;
	bh=TUSLEy7NX0depC2xUJjKRm0Bc95oUKfo4sgDOKg4uNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hTkqHZy9PhJnkyUzBrcer1xUK5uXgBRd58BhgZHwkSqd3suwpxVvLx00nBrWisgUb
	 74U+TVOK/xZgryKh5rm6em5HlJOHtTcFzTy8enM2mxZToKdLU1KXsidad/C7TO/FgR
	 nbZktRdQaJZIJrFyp7wqCWM0cb7UE+43spVh4+QE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 367/502] net: dsa: b53: clear stale state when creating an ARL entry
Date: Thu, 10 Dec 2026 14:38:35 +0100
Message-ID: <20261210134032.892073817@linuxfoundation.org>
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
index 1bf57aebc7e5c..3719149892977 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1801,9 +1801,13 @@ static int b53_arl_op(struct b53_device *dev, int op, int port,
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



