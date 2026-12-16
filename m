Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439719;
	b=OewqMZ35dshl1CE2Gj7RjZ8WCHtoEAOWY+bFU3WdSNQkHVhWMcPB5QKAcrrquIgMH+GG
	 6kN7ySIdp0PzZ4z98lw0waGAqkEvJbdCqUAc6h3Vvha3gzxq1+JkvTKdPqSMiHsm7l11z
	 HXfphmZA5LmHNKx0u2sj6+dGzjT2JP6TJlU7KLTXRzyFGjN1hRoTRNvcnxVOv1axj9u85
	 qwArSHuhLXje4+q5kkOiTpWxtK9zWvVbKEIKf7C4Dn5AbC2bzfT/rD7PHRxha/nevtFE/
	 XW28KeO+QjMqo0AjPVwXnW2DohZRRnE8cvi17lIFS3T6YlC0st3M0Sg0zMoNmQjU9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d048kx/j7iy6GLsWfUdrdTivQ7PoQ4XFmPpmO8CeVKA=;
	b=kZow6JWHMQqjBMa6Z8rxRCk0/TC36Yu8GYfnbm0j5jkzgbYWPyxPWZtTx4n3Tl+/L5Vv
	 r49XUo7kc6AnT9sWUNyLiMYCMn6JAjtmf87Wiiiw1souqFtOuwggsh6nOZOXCtwg+Wc5Z
	 tKwLJbISGNQX+8d4oxm591WN7YnXs6A/+yOzbUNd/zdN+xvKYf/VttlODGliHmnZzifSA
	 hfOYlA3oIq9cVXmdU26Cx3YvNLZRidkXY53pui1WE8iua5Bzu/RR2k+QYeZjPaqnMkC/y
	 WwYtwPs/6xZMzK7jH1x5RwA3HAEMff7zPdAZyAjqu/5DDmIkZm1xjQ4U2bx9P77i4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQjygjPS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3818F606A31D;
	Wed, 16 Dec 2026 16:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQjygjPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7701F00936;
	Wed, 16 Dec 2026 16:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439719;
	bh=d048kx/j7iy6GLsWfUdrdTivQ7PoQ4XFmPpmO8CeVKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wQjygjPSX9yM6C82+efw4R/UJEFkbw49CGugX+vLHjnleFQdxpLr+TT92ABzCvHHD
	 996WftKZLiDOn0M0+6BeUUsLptJyKwC6hfUFAI+oFulh4opYSq+tr558h1ukVlT9Xk
	 8p2E/OJ78W9tuQo8OWBJfuHq3xIq4E53hW3R8Ryk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 760/986] memstick: core: Remove the host ID after device_del()
Date: Wed, 16 Dec 2026 15:50:19 +0100
Message-ID: <20261216145347.137238162@linuxfoundation.org>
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
@@ -563,10 +563,10 @@ void memstick_remove_host(struct memstic
 	host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
 	mutex_unlock(&host->lock);
 
+	device_del(&host->dev);
 	spin_lock(&memstick_host_lock);
 	idr_remove(&memstick_host_idr, host->id);
 	spin_unlock(&memstick_host_lock);
-	device_del(&host->dev);
 }
 EXPORT_SYMBOL(memstick_remove_host);
 


