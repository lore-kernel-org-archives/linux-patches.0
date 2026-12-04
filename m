Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386940;
	b=see/foGZXEBHrVinoPwA2vg9M4KiLthF00wMv6iaB76yHlLSxb+Wqckg3l7NIvdwSURr
	 4+v41kFdxuqCNbPMXiaejH2dsG+opRv4PSa/Ec8x30l/1h1I7H5nYCnjQqC3leAD4VltU
	 WcVafOsekbYYUl0Go7dcClAY3XzgIOBA+FRD3yn1exVPn054t9paSXG2IEH/uIK4L9Jou
	 z+brtc7QtExSy9/kn9Cm0cpMm/iKJQI8a5b/jyppOLU4lOO51Z66rJhJl5hNgYFRsDeZv
	 sY1iIV0HfIt0DtOz6DHYs6Mxha36jUrVHsup0b8J7ZoEp044XmDyL1QuMjcSrJ0oWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UvkIx4hzTKenOeUcyQ58hFN+dA1VZm8BZQSgnwV4szU=;
	b=kPqvlPBPqWx4E9PcZqGAwcGDpFagyg5uIVsKFyNkxkVgv9fVZAekKolzZhN5zJlfC4WM
	 pEWy0HjY/Yue8CXi/En+YlZ3dLZ4R274DHF6ePhxWSISrY6EUNzPL971qbt7n5baNEMsj
	 IODjqHi/xlqF7bMch09CnWWq1y8cQW8gehClzuY/lGAFWZNS+dJF/d0Zfi1SCoQF7d4Ia
	 irw0tJ7FGvEUOKkJhvQk2F/odFjh0YDYM7Y2RtEIROKbJgyClisq0nhcXhB9W1mA+wbMH
	 EJVAjYyxLSoKS8HoHG5MRWDVmuR3go6qysa542uXRz4mwnqBB1U2WG2eGxGTaRZ45SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmIQ2f4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DE2606A32C;
	Fri,  4 Dec 2026 12:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XmIQ2f4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509E91F000C2;
	Fri,  4 Dec 2026 12:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386939;
	bh=UvkIx4hzTKenOeUcyQ58hFN+dA1VZm8BZQSgnwV4szU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XmIQ2f4bZtOmDkmT9LY051qdih9fHOLNYfy/f31I2Y7yhevuBZFicwMl18fVsQsrY
	 xkO11Ph9weQUumU6OraWUYgy71zn4PS15z7wO6+FpcIV450d2RQjOzKmnpwUJEvoHT
	 EIFj59Nbck4qJe089qIpgZW8nzLYiq/JQUUvQ/8g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 1155/1167] KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()
Date: Fri,  4 Dec 2026 19:09:42 +0900
Message-ID: <20261204100732.273266118@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Guicai Ma <maguicai@kylinos.cn>

commit f779bd424bf27e17cee57c94f068328be29f3662 upstream.

keyctl_pkey_e_d_s() frees the temporary 'in' and 'out' buffers with
kfree(). For encrypt, decrypt and sign operations these buffers hold
plaintext or other sensitive data.

Free them with kfree_sensitive() instead.

Closes: https://sashiko.dev/#/bug/linux-4199b169-0b8d-4055-9a71-6b5b79e38eb3
Fixes: 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops for asymmetric keys [ver #2]")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261124052849.940005-1-maguicai@kylinos.cn
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyctl_pkey.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/security/keys/keyctl_pkey.c
+++ b/security/keys/keyctl_pkey.c
@@ -323,9 +323,9 @@ out_up_key_sem:
 		ret = -EFAULT;
 
 error_out:
-	kfree(out);
+	kfree_sensitive(out);
 error_in:
-	kfree(in);
+	kfree_sensitive(in);
 error_params:
 	keyctl_pkey_params_free(&params);
 	return ret;


