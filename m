Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442102;
	b=XqD5R8iYmFyPmeeLf/T8W2xWhbVzs+XbiD/eswKwLNgjS7iSi5/NBBMjj98Ii41t8Wd7
	 +EfKBUo+0RBib5RYVVHfb0oqgFNMrhLBBzGcoKRYFGBMA9uf3ht7ZaNAzfrZVmeDQZhsN
	 jNEzBeoEXLDEJ7G3WA+z+96+FzVJxzdx53goiTyNzqx4xQSDAT99XstrtVJSSloy2TtPm
	 84oNS/p1DS33288tknD++wrddGb1OSbxI49Leg1Gt9dYyiLjGKXqidiZOd6fhV4ydBenk
	 3W2dPS/rAZ3/je6HhKpJUxO+LZaO2dJ9Aa42tcgCkzVueo15BbU/hI+S90TIdM6ARAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ksVW/htZpRaPJ2ZTYTPZta6mGRVOCRCqvoQy+9Kl5o=;
	b=YOzx0zNwtCxHT/Gm7VK0mf8R5yRluz+hxcdsjICHeleumAwo65VHXZRoldptIKDOXZse
	 mZyUBBUsjofzMG8mhW1qYzUXhR4q2jHBic2xU1Jq0vak76Bzr8hc/xNkVT92wGw9e2kMF
	 9MnDlYpErpg7dZ/FqZXzdbpjHrQvvN9TD/VCGF9HJz2TTDduxcoIjrVkxKOg66X1A1Vi8
	 a87Rk0UF4SkY2JdEAMeh6U0NgUBpHfE+i8GFS13yFxYNZc4/GKxIpeULupEHOIkV65ceQ
	 rSRbwXJ95bSPCBC2Q+ltX8tfCtt9kX/1Yl6SQskyN0rIWDVrBW0QJq4PjzTG9mv2xvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdRubb0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794F7606A31D;
	Wed, 16 Dec 2026 17:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vdRubb0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C444C1F00936;
	Wed, 16 Dec 2026 17:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442102;
	bh=6ksVW/htZpRaPJ2ZTYTPZta6mGRVOCRCqvoQy+9Kl5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vdRubb0iVwae8kSaXTwQEmy8IGuy+AS0A9hjuUWXXWuF/oRzaJ+zcpN1xJve8u5W5
	 bsbFiltQwyt2Hje+8TfVhq7z/SnNyJSSLDNPPTjZ29tEA60xiEf4rzIqyFlSj97yTc
	 V2rjFKO1KQlx6OFpE/cD2zSyWGxA2dI+bCIQ3WlI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 660/747] memstick: core: Remove the host ID after device_del()
Date: Wed, 16 Dec 2026 15:52:10 +0100
Message-ID: <20261216145323.221272572@linuxfoundation.org>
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
@@ -555,10 +555,10 @@ void memstick_remove_host(struct memstic
 	host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
 	mutex_unlock(&host->lock);
 
+	device_del(&host->dev);
 	spin_lock(&memstick_host_lock);
 	idr_remove(&memstick_host_idr, host->id);
 	spin_unlock(&memstick_host_lock);
-	device_del(&host->dev);
 }
 EXPORT_SYMBOL(memstick_remove_host);
 


