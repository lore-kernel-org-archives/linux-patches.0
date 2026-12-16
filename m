Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436134;
	b=SoYPN/Dg0rESSrXrwhpNANG6wvO9LCz6zkov3XucnOiv1CKKGDwecfZiW1zKeJahSdIO
	 WmG+k6mw1sVgO/AguCV0/lIEzohKAXI6WszTH0/xOAEb3KxLLtm16hBvHt887aRbdIuRI
	 jWjPjCcUiCtr/CFegCFGP4hWxsV1eC/A0UkeKMkCV0i2Fp0OwM7uoqR0WZbyDCC7FRgnm
	 UCudpP9MLEciCS7csq2WXHCUW/+3xVEDkSJAE1k18V7qC0ueB6LLGZvWq+qxsAHKJlTzs
	 ii66i+as8vHhy4ms32kTNuqG4JZer9+cMo/2MGkHVgWrCCjdv57x8ceeS+lOAb3RXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bwm2v4s7vpK+UClVktX8GYzSb0kGhy3bTSHTp0nSFk=;
	b=mcbLC4FyDDqbkS8LelgJa9JjbgPoowTYu43cGq2oIBs88yuhk758bSxBQvi3s9ChLo8z
	 +G3Fad7CXuHfX7WtpjWVMBP3u4ehCNIFH8XM5i6UEr67DCDqWRGLxfjA7m62HHRoGIZcY
	 FsZh8V+S25ppFsNgEDAJjst037vh8UH/9ssEYK0F+WI0uILOPljWZeN9tPnlb19ZiyMSJ
	 mNm+tXBOtHwMFGLD6XX4oYii9sD7MMS1YvS+xTvYXKYa/ucJHwfx6TgU06j3ry8jAQFj6
	 RHXrYpPqE+1qt8VZfdtcfdyNb8Llkz2IQPNkk8yWxrNF9M+ALcxTgxAj55wRNtpBRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8cv8+re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714E5606A693;
	Wed, 16 Dec 2026 15:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8cv8+re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD08E1F01D65;
	Wed, 16 Dec 2026 15:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436134;
	bh=0bwm2v4s7vpK+UClVktX8GYzSb0kGhy3bTSHTp0nSFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F8cv8+reyHGbiLBcfM4fDhLf07XgWgmmDHll+bmmwcbdQaGSpJerdSKD8RLfIKZtM
	 RwZGIoqTAg8qt3LCEH+JzXvEdmb5fRHjTyzELYam/+tQDdy72fKk5p5T9lAsFLQsIM
	 PnQ+82G46sasdFJ3qkgKCmZznARJQoV06NQBllwk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0899/1124] memstick: core: Remove the host ID after device_del()
Date: Wed, 16 Dec 2026 15:50:40 +0100
Message-ID: <20261216145405.307114005@linuxfoundation.org>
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

From: Changyul Lee <lcy8047@gmail.com>

commit ff5b4dee2ef3622c3fe6ad0286923458343a7a7b upstream.

memstick_remove_host() removes the host ID from memstick_host_idr
before device_del() removes the "memstick<N>" device. A host added in
between, for example by another card reader being probed, can get the
same ID, and its device_add() fails:

  sysfs: cannot create duplicate filename '/class/memstick_host/memstick0'

Remove the ID after device_del(), as the error path of
memstick_add_host() already does.

Fixes: baf8532a147d ("memstick: initial commit for Sony MemoryStick support")
Cc: stable@vger.kernel.org
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/memstick.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/core/memstick.c
+++ b/drivers/memstick/core/memstick.c
@@ -561,10 +561,10 @@ void memstick_remove_host(struct memstic
 	host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
 	mutex_unlock(&host->lock);
 
+	device_del(&host->dev);
 	spin_lock(&memstick_host_lock);
 	idr_remove(&memstick_host_idr, host->id);
 	spin_unlock(&memstick_host_lock);
-	device_del(&host->dev);
 }
 EXPORT_SYMBOL(memstick_remove_host);
 


