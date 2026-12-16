Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443716;
	b=zVRj8MUHupLmm3obwHm/Reo3QqKCAhyYBiKWqZ1IZlABOrIURl2dtAV76FHFT7cwBYBB
	 qE+NvOYZhNUg2uLoxTld7ylNkeZ/+RJXGeiVuAA5hJPlDcLT72t8zCPyzjoVndYttHZwX
	 kRXQx84o53tRdKK19l3/7Tvnu5FgCs565gj342pCJe2XGN5u+kHxl3v6l46m9u3IASoJG
	 e5ccO3S2oPU/ld6IUpw8VegX2FT+w1tT5vmqg3b20/UEQpCDyjBxVi19TlM79GcGFqVpP
	 IhJnBvWNpBwfPPHg0mVUjyvjWfObfI0boo/EF2y2luEEDHRHAMgCNVnGqTrM+j7FW/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dITgS0+QAUF0nTqJBB/2DeQScieUmROpt+tGdKpjQNA=;
	b=oZxRrq0jW5rX0yxLF5H9eFFwFJPGd+tVH6kRWBoG5nbEhBEI5Fy3FRo+q4qDWDmwlaKG
	 yj/XSHV89fV1xRE+6Vf0ruaN17pa0YULdU1rR5SMG0UwbnvzNdmtZN6/wPy/LHNYltnc4
	 WSRE8pSJZJZnftHBRUJqi9ZvR3450rpHk+sgS6wDYV0a/U1NYmlP1vL2AITVBc0kFfVFn
	 7mRSwkZI4b7hv7tBCRK2Lypz8JOhv2gdq9kfzi6/+ybMFpKSUkuuhUqgt462MQjygNCEB
	 eS1UPSBMUvInx3zanvO2AFYBdmd7D9Hpj0mNLzi0U84g50DGPBdoDNNH9qXaS680AkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FQgh9z9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A7A606A338;
	Wed, 16 Dec 2026 17:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FQgh9z9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E011F01566;
	Wed, 16 Dec 2026 17:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443715;
	bh=dITgS0+QAUF0nTqJBB/2DeQScieUmROpt+tGdKpjQNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FQgh9z9Qgh4pRoRrBTtVRGUevnktNnN1QzuwQGf/qbJPouMuN+f9LrWtl00dtWJX0
	 8AMU2rKj/6YKZpGh9uLHWagkVXYQCknxJ/0rR+60O0hrsUl3f43gc+F659/+fI5C/g
	 4Fy6j+uGz0ZNA9RsMvrjIVy8lSP162x5cydCGDFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 6.6 483/631] usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
Date: Wed, 16 Dec 2026 15:50:59 +0100
Message-ID: <20261216145306.923030463@linuxfoundation.org>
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

From: Ingo Rohloff <ingo.rohloff@lauterbach.com>

commit 101813b8015a53f0e7d118f4e201ec368e7902fa upstream.

This fixes commit 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime
handling").  The problem is that the previous patch calls mmgrab() for
reads and writes, but it only calls mmdrop() for reads.  So with each
completed async IO write (via an USB IN endpoint) the number of mm_count
increases.

Signed-off-by: Ingo Rohloff <ingo.rohloff@lauterbach.com>
Link: https://lore.kernel.org/r/20260901120908.14386-4-ingo.rohloff@lauterbach.com
Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
Cc: stable <stable@kernel.org>
Acked-by: Neill Kapron <nkapron@google.com>
Reviewed-by: Hongyu Xie <xiehongyu1@kylinos.cn>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261109103714.4000-1-ingo.rohloff@lauterbach.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_fs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -861,8 +861,8 @@ static void ffs_user_copy_worker(struct
 		} else {
 			ret = -EFAULT;
 		}
-		mmdrop(io_data->mm);
 	}
+	mmdrop(io_data->mm);
 
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 


