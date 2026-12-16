Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439317;
	b=p9L7AxnHj7fNGFyYBnx/kpwMqahOWNeSXEIrgzjlC/dVxDMkMHvQtz7D3RKK8bg2Qh37
	 BtL0OctRrLPjNc3f1MrIfDT34fpl+s+wp57c4QP/pBpMC5nQG7GtW605qmfoTSI25e/oH
	 Qe2TENe+G73tvixTLSq84fjwsQApnGEaz4MFwHSNhlkVkdeGNAfIqlyvOmo65BElsf2kg
	 wGlsCwZHFbcrlnb8hzpxQgru1Cmxx92eI3i5ymq4B6qvClbkxbTNbdeNwfd272oP0a/mb
	 lF6lWXCQFFgQ/AMsfaewTCNgZdlpFuWa4/02FH2n9L7g/Q2RvDzDoC4+55SIlD8bQRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e6wnRYm48S6gvM3NDhbCeFxQDuPxgyD1m+ApAZ0pxiQ=;
	b=c8QMsTW1rdk4fLuefB9X2Z5kaB7blPja4btQQH2U6Bf1kQkE/co1deb0p2b/bHxF8ND0
	 gCInVdcckCv7TXVV2NTYjfHnQNkG8zrIX7uj9PwAsNcxyJvjmBiCE1hLYOOfT53gge5fK
	 matDq4NUuHG8MKat2F6Giu9Soz8LlQ7YBZyvi3m/Wvy4luuRhtDUNd3s9Am4yio2alMxM
	 vZ1dFuP4/yuW/H3ZCIBTIDEVK+EObpmpRLnxbQ0wwVB6aGIbXbWnSOJ4+1aQ8ufekolkz
	 /zf4ZM3YUFJb02ZpJp/scr1WQcLtV4HWJHRyixfX7I1olaEkWRuKXIVfEoiv+MpH0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hR/TaW5d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1631606A31D;
	Wed, 16 Dec 2026 16:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hR/TaW5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013DE1F00936;
	Wed, 16 Dec 2026 16:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439317;
	bh=e6wnRYm48S6gvM3NDhbCeFxQDuPxgyD1m+ApAZ0pxiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hR/TaW5d+ZAm6IA0gXrWn/1pnFD4mkvE8vriFQrpQ42gl+dXKtwVX7ASNdH5PdANQ
	 PeBslm/1CDnmKvJezvTr6YxA+t/YdPHP7m1/bItlJfrIpdxicPkREyAcd5BAedES+P
	 7fU2ahcPxkpB5mL5LQmTkkYc+PUOq9WW4Je+Ui7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 6.18 654/986] thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY
Date: Wed, 16 Dec 2026 15:48:33 +0100
Message-ID: <20261216145344.572851988@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1244,7 +1244,7 @@ static int tb_xdomain_get_uuid(struct tb
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to read remote UUID\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "got remote UUID %pUb\n", &uuid);
@@ -1299,7 +1299,7 @@ static int tb_xdomain_get_link_status(st
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to receive remote link status\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "remote link supports width %#x speed %#x\n", slw, sls);
@@ -1346,7 +1346,7 @@ static int tb_xdomain_link_state_change(
 			return -EAGAIN;
 		}
 		dev_err(&xd->dev, "failed request link state change, aborting\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "received link state change response\n");
@@ -1438,7 +1438,7 @@ static int tb_xdomain_get_properties(str
 		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
 			xd->remote_uuid);
 
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	mutex_lock(&xd->lock);


