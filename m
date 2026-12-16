Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441863;
	b=epTmSoxdtTTDnDmNp5Z4UGxeLTjTRluWl5xIyYOfWFNSYL0Gx2vBAfdKjTYXFtLoJmRF
	 +7OMu9jhXBoD9TmnWcuDzhki4HcVpUAMxc/7AuvWr/hrd/36ginX5cSuji0p5cJnq2dvt
	 ANSxPBCdbGticO8cELzBiAT9Mm44SLgAjKPo5W3FsOltVvjtKn+vOG8mEi8U0ktNSXGKq
	 hDY4HOqmK4ut4eEBBDMRQj1fQatXMB2wjD0y/vNBypvEHGUuTlG3PjI4V3cN0Ehf9txud
	 PBe6yaDiQX25LBZGd9MS/QkKM0KipwoF+VjOqtr18jxselufWUDm13qiyYAiDUpdWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXay68iNJDRGBnnnW7ailDPZ8qPTr9dP/3++d/YY50g=;
	b=taux0gpqUWYM9FeZOwjVdzk1gY0Abeg5QXGaudkOEnNBmfUE+06PimS/vuBp9JyBuR97
	 nBVIor/fHoA4j4neoqpbQ6AADXe8GOKXfnxLJDJ18SLmO4FZXOS7UuPYRqG6skZtKT9BE
	 VtDDyrmHDUMorkNZlHNwcoqlPOIFts0i8eZuQLDy0Z4cQDjfHBXNwT+I/ly+G+rSNDa1h
	 KpzVm/NtCaau5iwEQ/TEowHyfv0cd+EWdiY+8jiQCXSwpSyXG1RcDBoOExH7TakE+dFG6
	 mi+EIciOf6diGkmZM/kQn/Z2q0Zbq3Pe6s2QS1iLfAqoeW+og2tYBrMC1AYZFlIg99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FN1zVnZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A32D606A31D;
	Wed, 16 Dec 2026 17:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FN1zVnZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B171F01562;
	Wed, 16 Dec 2026 17:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441863;
	bh=VXay68iNJDRGBnnnW7ailDPZ8qPTr9dP/3++d/YY50g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1FN1zVnZVMITo31/Zh5j2eEdOO7bIWCr+8NtqSy8VGkC+t+q4JJ1cDWI5mOSo6LxG
	 Ecz+ucV2i4EqHEruhEwXOsvG4ayfl/Ck2Yg90YqhEqjusmfKlDv9Kgnq4zyDSf7pVd
	 g7klCXLlMr4VAq/kmMpSZQYSecVWIUr+LRStDlEo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 6.12 576/747] thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READY
Date: Wed, 16 Dec 2026 15:50:46 +0100
Message-ID: <20261216145321.226450004@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


