Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435638;
	b=g8ky3anQwWAuTsTYAliWLe11YjU0/n98nyY//ssQwkMY9OShRxdc2OeN5U5YnL3wKTfO
	 W8x1KYhHwQedLZwAfhOPkS9CgKpuu0JG/gb0w1+s36HQ3OpsxZ52PsXOR3bGivnzqXcdx
	 mtFcW67X2uMA48mPY4DV5iZkDTTIy1R1ca1qsu20w3Qkt7iKzDaEgcsUGOxyfqbp7+jW8
	 uuQ//VJlWOuPWTHGPxVacuYxp9Qk2Pou4sT7KgPS7eC4dFZLcMd/wEhkwpY92RAP6Qw8G
	 wL2Gy2xiNdXTpuYWPdDzPYLFqf0saNb+DHGg1PEWykelBfBEW9uqZSkupCbTMr9fYnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KayUzLzYYR7vQ1V/06LVZEURN5N+PFpGCy+sXArm8HE=;
	b=mHfh4TW7SFEl7Ha4H7Yj6mjactYFXqyYDtpBLWkGs7zRHMnchACfv05+lx7ECq4Pwuwd
	 XV5Gv0z/oteg4K+cvTXWKLWFcSq8UDKg1tRRYMj+7ifROd34+cZ55RhlhOPaaG9e0iFDB
	 Gp9GZXUBYJAQi2YqM2EmJaqqFuHm0ilkcaN5zkUf18k0lDOdLBSX+gHLH4NJoHZSzcvu1
	 XiqQSut/wcf9GuiL6dOeP9CdUNg9aX2qr2ascPXZFUGwmc/cXNbJkE3By817QUl8AyjHQ
	 JRv4Y8dQ7gMGusT4BeVtI384BLOulDaQgxWQFrdQgBhvUpwEiuA1DwMeNpfcy2DXHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7v37xO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC8C606A31D;
	Wed, 16 Dec 2026 15:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f7v37xO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038891F01562;
	Wed, 16 Dec 2026 15:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435638;
	bh=KayUzLzYYR7vQ1V/06LVZEURN5N+PFpGCy+sXArm8HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7v37xO+juwdnvfF0reZ/JzkrRMjmU2btLDDRvj8Lkp5m7ELVzMpx2uXd/1sV4PCj
	 XgQTpRO9j+iEnh7ORwvjqKImOM+Fvz5bQTxFA5t2Rq/vijQW/ThE4UTpE5s/WgA/DF
	 HxgQ/hK8NUt2eLg4QznJGijCiyDpKVjipoOADYV4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 7.3 0770/1124] thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY
Date: Wed, 16 Dec 2026 15:48:31 +0100
Message-ID: <20261216145402.095109757@linuxfoundation.org>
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
@@ -1370,7 +1370,7 @@ static int tb_xdomain_get_uuid(struct tb
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to read remote UUID\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "got remote UUID %pUb\n", &uuid);
@@ -1425,7 +1425,7 @@ static int tb_xdomain_get_link_status(st
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to receive remote link status\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "remote link supports width %#x speed %#x\n", slw, sls);
@@ -1472,7 +1472,7 @@ static int tb_xdomain_link_state_change(
 			return -EAGAIN;
 		}
 		dev_err(&xd->dev, "failed request link state change, aborting\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "received link state change response\n");
@@ -1564,7 +1564,7 @@ static int tb_xdomain_get_properties(str
 		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
 			xd->remote_uuid);
 
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	mutex_lock(&xd->lock);


