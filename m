Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916745;
	b=BaPwazRhou6wZxS3lAFZwPO7sNii9o4DUi/IfZ2GJfVGO8Z30NgkhOnGM38RjHSQtffl
	 D60qI20ZmNHmpo5YksL9ORPULdS9urTQv2bxNZoRBxblRZyvx27YZxATUEoWCoDzuT3eh
	 9v/8Yw0t3Q6xaI1/doOgGDirvVIoKMCCXboiG5pDcwIDmZRRpswxhnISAy+4H33MhRN3f
	 BxBSKLvKBnw2tEZBk8X9YoBvvFU4Qqzh7rpDaQ09rsbsfTS4ThInIpCLeLAcbyg4rY60Z
	 KMb/Ip3bPNKkvbVycNxp9M6O6HpaCCiF91H4SrVfwn9zGrDx/i/w+c2GjUXLKDoKeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P49eSpQAzB83xHo7P8bTKp3Nal/U+utGIRvVbEXqX3M=;
	b=LrMV4cAEZ69nkG5C0+9kPVA/V027haA8ctiqGOp+2eEFrHijeg3S2CD69xX7z3heb4Jf
	 IMsAHkX8iY57Sr+VTDp9+LBENoeXc4tTj7Dww/ToGEhftGoq5/rt7DVBa3tze3gGvnzwl
	 m0+fa5YvPPYntYgfoLjiY5rdK5LAWHsH9R3MVuAfakMHIe+CCC7Pe6eWS5oc7zGM4wKfW
	 DOEKkxF6gUYOjrHLPfLgPByXvHA3E4EDHyOrltGUgjVf3DoMZ+2As7/R5KemDhgbu/8Lo
	 WEzbArvwKllIrzHQ7z0kFh4incVMLayLHqftxOSCskZVth5DJSnF4UJQojvHWStWekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XCbjcN71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D49606A33B;
	Thu, 10 Dec 2026 15:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XCbjcN71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B211F00A12;
	Thu, 10 Dec 2026 15:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916745;
	bh=P49eSpQAzB83xHo7P8bTKp3Nal/U+utGIRvVbEXqX3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XCbjcN71a9RtZx9CoyT1gG9va6CRbvI0iNDQhAgZfMszy6EmrGenpMn910cl1ouFj
	 40g+Lmkl0XHwHDhV4nsEWhwRiNhxSZDlyHDJr39CSF+hLgqBuGeKWhj56wO2gqHqiD
	 xVKw2Kmlvikzf2Ym7P3OWRK2oK8q//r6z586HTxI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Fang Xieyan <fangxy@xiaopeng.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 485/502] usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check
Date: Thu, 10 Dec 2026 14:40:33 +0100
Message-ID: <20261210134035.978386160@linuxfoundation.org>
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

From: Fang Xieyan <fangxy@xiaopeng.com>

commit 232ff0632f8ca3f212c3fa97521419a640f9c8f3 upstream.

ep_from_windex() checks whether idx is greater than
hsotg->num_of_eps. However, num_of_eps includes EP0, so valid
endpoint indices are in the range [0, num_of_eps - 1].

When idx equals num_of_eps, index_to_ep() accesses the endpoint
array beyond the configured range. This results in an out-of-bounds
access when num_of_eps equals MAX_EPS_CHANNELS. Otherwise, the
zero-initialized array entry is NULL and the request is rejected.

Reject indices greater than or equal to num_of_eps.

Fixes: c6f5c050e2a7 ("usb: dwc2: gadget: add bi-directional endpoint support")
Cc: stable@kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20261105034946.20566-1-fangxy@xiaopeng.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc2/gadget.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -1582,7 +1582,7 @@ static struct dwc2_hsotg_ep *ep_from_win
 	if (windex >= 0x100)
 		return NULL;
 
-	if (idx > hsotg->num_of_eps)
+	if (idx >= hsotg->num_of_eps)
 		return NULL;
 
 	return index_to_ep(hsotg, idx, dir);


