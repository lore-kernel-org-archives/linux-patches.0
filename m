Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439323;
	b=qDRk2z3OlwNvUFwl8j2fbde3IHLzKdxYjnBTuwb0ZBHW7f2wrMsqlyLPHbSJkkuNGCnX
	 Bxkrgdsp4GQuPowBqd4QBoc76udr+3/Ji4UN4+vDx9Bypu++wmmWJNKMEYlfNKee/D1bL
	 9PvEI6zxO7Naw/sa0Ya+YzzI6GQG48pxJViL+fldP1Z+EIQM+OiCGvSq7+Sw9iXor+7U8
	 oYHqZNGCI0zg6H+gSOarLEpvRgQpd7ZsroAqw9X1GMAoy3F7ZBNFz4HLZ43PEECzPq+BC
	 DcnHsT8JzCiszFXUoMEZoy4RSzInFzRY/LQNVG2FQSFYFbNHK5Y6yUyQdyOTpjrlCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ctlc/H9I/pE2Eep/EJbNh4RAgwYWKeYk4r4Ts7vHLgE=;
	b=cJ3eoffCGc8Br62xiJv2L9itWL/li8lVuLtDz2Ezo0Z1NEHwLuA39D6KE+6q0fhpBiaC
	 YTNRfjlHlWvDgX0Z+nEFfvRQf+RlkAfF3YL29EAg3Ps0vzDz/7BRk2VfVmL2lvkSbtdA/
	 Bw3S8miGRlHmOSvlCLJAQWfBtD+eoDorz5fOIQCFdBNc8o2Xef17I5g21+mvHGugLYglv
	 qVen56nnUVaPkjd49aKjvYoL/YB2IHdvyn8+aWbJz7OuncNaoLuBxuSXAJgepwTS+WqMi
	 g+PzlxnKM3s60dxsCDsdw/ClxER5rVnXldxfbrng9G+ZPBguCvgU7rnKCuDiEUg5+Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mkqr/Nxf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6FD606A31D;
	Wed, 16 Dec 2026 16:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mkqr/Nxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1C41F00936;
	Wed, 16 Dec 2026 16:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439323;
	bh=Ctlc/H9I/pE2Eep/EJbNh4RAgwYWKeYk4r4Ts7vHLgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mkqr/NxfJ5i1Fnv2Eri7mL07fG7hFshCqT194JVZK6D2Dv5qMCSXAfXxDGkrA5mcg
	 rblKXZpTOjZkmYx302xvcrheT6nb+cQQ9BHfJou6JyGRXKmiNtAFwT+MEo83PTiWit
	 8XfwGR1mmqziSO0LHZnOBr9SeQc/CtiTCKF36Nps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JaeGwon Go <ceo@logictree.app>,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 6.18 656/986] thunderbolt: Send header-only XDomain properties changed response
Date: Wed, 16 Dec 2026 15:48:35 +0100
Message-ID: <20261216145344.620401477@linuxfoundation.org>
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

From: JaeGwon Go <ceo@logictree.app>

commit f1ae606eb404bca2498b9ad69b923073655556e4 upstream.

Commit 19813551701d ("thunderbolt: xdomain: Avoid potential stack OOB
read") turned struct tb_xdp_properties_changed_response into a union of
struct tb_xdp_error_response and struct tb_xdp_header, so that
tb_xdp_handle_error() can safely read the error field of a received
response. tb_xdp_properties_changed_response() still sends sizeof(res),
so since that commit the response Linux sends is 36 bytes instead of
32: it carries the zeroed error field, and its XDomain length field
says 6 dwords instead of 5. The other responses changed by that commit
are not affected, because their non-error members are already larger
than struct tb_xdp_error_response.

macOS sends this response as the header only. macOS 27.2 (26B123) keeps
re-sending PROPERTIES_CHANGED_REQUEST when it gets the longer response:
after link-up it repeats the request every 1.5 s, ten times, and then
resets the link, about 15 seconds after it came up. thunderbolt-net
logs in and passes traffic before the reset. The same host stayed
connected to the same Mac for about 23 hours while the Mac ran macOS
27.0.1, so the change in behavior came with macOS 27.2.

Send only the header again, as before that commit. The union stays, so
a received response still has room for the error field. Linux
requesters accept the shorter response: tb_xdomain_match() requires
only frame.size >= response_size / 4, and tb_xdp_handle_error() reads
the error field only when the type is ERROR_RESPONSE.

Tested on an ASMedia ASM4242 USB4 host running an Ubuntu 7.0.0-38
kernel, connected to a Mac17,6 running macOS 27.2. With this change
macOS stops re-sending after the first answers, and tracing shows an
8-dword response with length 5, the same as the response macOS sends.
The link has stayed up for over 1.5 hours, about 80 minutes of which
carried a multi-gigabyte transfer every few minutes. Not tested: a
Linux peer, the error response path, and macOS releases other than
27.2.

The analysis, the fix and the tests were done with an AI coding
assistant.

Fixes: 19813551701d ("thunderbolt: xdomain: Avoid potential stack OOB read")
Cc: stable@vger.kernel.org
Signed-off-by: JaeGwon Go <ceo@logictree.app>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thunderbolt/xdomain.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -509,8 +509,8 @@ tb_xdp_properties_changed_response(struc
 
 	memset(&res, 0, sizeof(res));
 	tb_xdp_fill_header(&res.hdr, route, sequence,
-			   PROPERTIES_CHANGED_RESPONSE, sizeof(res));
-	return __tb_xdomain_response(ctl, &res, sizeof(res),
+			   PROPERTIES_CHANGED_RESPONSE, sizeof(res.hdr));
+	return __tb_xdomain_response(ctl, &res.hdr, sizeof(res.hdr),
 				     TB_CFG_PKG_XDOMAIN_RESP);
 }
 


