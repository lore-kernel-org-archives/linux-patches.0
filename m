Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443845;
	b=KzH7IRza5ktogN0EuJuQA8QQmI7SaUibVWimgYw1mIzA8QlpduyDy6VrAg8Iveb8FFew
	 20n362RZJnWkL7iQbwTYRdtU2l2gjW1LssUx/G79W5TiR/YNOBx7IlkUU2YA6P8IZqBoX
	 eBPLVF1HZPxKb5kV+n6UkN/McV+lFU0sv9MalXQR9+Mv1GPdV3pt0zSPJPtPnhV1hMjqm
	 jqk/pTT0g4oISCfQd7n6Fyo71sHPo2blDrY0ijMaPNbXGvftuwOKicCVOU2x3WuXkQFWz
	 lhiNrQDTVIu5baoAYBV11cuIzWpc8qySrrrtND/cllCzrQelSlf5usSPSYFKM9gY3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Rly5D6YbuXDQ8QXiQH5X/NF21olLir+m2r0MfIQpuw=;
	b=nWBOu/qsfQtklOJAN1QQ4dBiz73wPkRjCTYCoXm3+ozJogckaAR5DudC3OqcTDBlRs3l
	 bVO6KYR6EvVrVK1oJlBqDxhaPTXHAjH7rDc2wmiXDVa6h4HfKYhBUw8HoxxmxzfxwqhI9
	 rjohBCJZyMq7Wn/K9Lz2WsFqW4WBD2EF27UWKeMrq9X8GrFgSmdtGet13BooKkGHRpDvi
	 SOSRGvSvV8TJhvTdgldjsWM2FC1velpkVeNnxNrDJOKiGwDu1jU/NxB9PQ8VNem4K8d0o
	 jjcn5P9IQHDAQMsNOYqGFiECiD4cy/JjDkGZQpcw8mlkExVyINye5PbSa36KZnbxAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OLs7ZvVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29D9606A33F;
	Wed, 16 Dec 2026 17:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OLs7ZvVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2362B1F01562;
	Wed, 16 Dec 2026 17:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443845;
	bh=4Rly5D6YbuXDQ8QXiQH5X/NF21olLir+m2r0MfIQpuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLs7ZvVyA7jL5uAQnOY4exBnEUV4nVbmUovnZ0KUoUOWcE2vpfCyjhV4a27Q9R0NP
	 MAmDH5NV8pfM9mRX+7piwliBGZths33NkVIjNS7+Eg7JO51V9XVOX4+y65qACU1yxe
	 b1c4FJXiFYJPKFDP03htOI6NApTR7wvlx9lrgbGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 6.6 493/631] thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY
Date: Wed, 16 Dec 2026 15:51:09 +0100
Message-ID: <20261216145307.204208511@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Mika Westerberg <mika.westerberg@linux.intel.com>

commit a026947e08d65375df593de2d02fbfacdf34b173 upstream.

The XDomain protocol retries the message when it gets -EAGAIN from the
handler. However, this also happens if the remote peer replies with
ERROR_NOT_READY as tb_xdp_handle_error() also returns -EAGAIN. This can
lead to infinite retry loop. Fix this by returning -ETIMEDOUT in that
case.

Cc: stable@vger.kernel.org
Fixes: 8e1de7042596 ("thunderbolt: Add support for XDomain lane bonding")
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thunderbolt/xdomain.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -1240,7 +1240,7 @@ static int tb_xdomain_get_uuid(struct tb
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to read remote UUID\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "got remote UUID %pUb\n", &uuid);
@@ -1295,7 +1295,7 @@ static int tb_xdomain_get_link_status(st
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to receive remote link status\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "remote link supports width %#x speed %#x\n", slw, sls);
@@ -1342,7 +1342,7 @@ static int tb_xdomain_link_state_change(
 			return -EAGAIN;
 		}
 		dev_err(&xd->dev, "failed request link state change, aborting\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "received link state change response\n");
@@ -1434,7 +1434,7 @@ static int tb_xdomain_get_properties(str
 		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
 			xd->remote_uuid);
 
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	mutex_lock(&xd->lock);


