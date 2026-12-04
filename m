Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382269;
	b=wCjNxIsRC3UvaGI8RjtHM97RU//RH6hdh0eji4K0o6seUgHhTqvzY2oHZy00M4behzVi
	 AC3DbvDD61JTujfJfkf1pB8dkU/VTrSfJURrZXZAtcJg1NiYR/IM9KIcdVamVIYS+exjA
	 GhAKqvKTxJanLIQ5lHmzAhzoLjCQipODV4Szw8HYu1oSOjQ01NuWqozNcuYWsjn93xuVX
	 cFWTNBHZNtCFTDLaZuqNcZLK3i9kgPo59RxdhMjb2IiyFd8MyXHIbzjJjT/36ycKQAyi9
	 JUUHf26t8Dyf+4ma3p2jpx5l+HyCiyme2+ecy/iM4Q6hMIMk4GDBIoI+b9l2ZrRmxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FVCslj9ckOoL7vZM3hMPzrsgyrKvsywuLAeelZPs1Zk=;
	b=O/0K8QsY4NUU7DFxgchm5/EnjjZ/NG8+I1136IcyQoaz/6cKyJhmrp/LNYxDnZpGl37+
	 jDsPxSGTfCxUOLziL6uzcm+LS4AQCCrZii6CDgx4dE+liQYlp8OUJcW6noIBeySj6DOaY
	 9j8IBoX1/W2z71KaAL/NCOu+AnTpgBPVP63y+HM8WtxeErDEIeInXpfY6RR5jmyAaRaLY
	 tSfZxZ+Ta4W3IQeLY0XfqLh0qho4vCrQsZqJnzqX6EN02vjN9SN4qjTdwMAVQTPQXk7NN
	 Csz1+Cmk1iOw18DzAgK9zV9xK+aBuFYEpL9d9eQjzlFDvxw68b1DfmsV1cuIZ/FUBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCYriohc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC815606A322;
	Fri,  4 Dec 2026 11:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCYriohc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E252E1F000C2;
	Fri,  4 Dec 2026 11:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382269;
	bh=FVCslj9ckOoL7vZM3hMPzrsgyrKvsywuLAeelZPs1Zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uCYriohcDPet7YECPBGPw1/oAFU8DSVf+t5Pijg083sCmvTRTWxvV4xecstyCvlli
	 D3V7JLB7HJF1Pu0H143RzQRoEUGehmaD8i6AMTuGNwNar/nT6ILM43URA56Rk81xz/
	 v1smXv/7LoQOII2Gm7kI+DUqTCv8st74ouKUMxc4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.18 381/703] drm/vmwgfx: log missing primary planes only once
Date: Fri,  4 Dec 2026 19:04:40 +0900
Message-ID: <20261204100637.977218300@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

commit f01848d84577e5860a187eea64f5321acaf1f893 upstream.

Stop filling kernel logs due to something that's not even a bug. Some
igt tests, e.g. kms_flip trigger this message ~17000 times which makes
all the other diagnostics almost impossible to find.

Just inform the user about this condition once and let it through
afterward.

Fixes: a60ccade88f9 ("drm/vmwgfx: Fix crtc's atomic check conditional")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215540.3008997-1-zack.rusin@broadcom.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -147,9 +147,8 @@ int vmw_du_crtc_atomic_check(struct drm_
 	 * some actual rendering so give a clue as why it's blank.
 	 */
 	if (new_state->enable && !has_primary)
-		drm_dbg_driver(&vmw->drm,
-			       "CRTC without a primary plane will be blank.\n");
-
+		drm_info_once(&vmw->drm,
+			      "CRTC without a primary plane will be blank.\n");
 
 	if (new_state->connector_mask != connector_mask &&
 	    new_state->connector_mask != 0) {


