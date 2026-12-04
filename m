Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382618;
	b=ipSPEX2JSJsbpNrhHT255Jrn+4NGZRxhrmK6HV6cMcvyGQX4sqv0bnt2vBc6jdoUAchk
	 MoQu13tp78qBFU0uFLDCefhYb+TSXcTQ8MeEIwi90IG0rjwVG2wBxvjJ3SgEofM6WIqbe
	 /xq8WelEDQp65YsAq7mEl3YjrnEQsJZASkhUm1ToiiI2Y3ltDwBUzdGzvxFv6DCxcYVq7
	 epRiMhihK5aTFF2IQu5UnAE8yz9S0ylTEAYPYFBVT0l/hPOIoTk/zOX0jMOf7op8aCuM+
	 kPYvH1vk8uZ8LcWPOCKDwC3a+9uQC+XkP6ES1HpTUAch6q5OM23cZwKt+A7FCP05heg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4pUsjq885/arCiFdCcNLHLttdVQG57Nwt/t8rqocM=;
	b=IsTeEG+zAijyAe7i9uemG3huakzpgmMm2ONl1+Bb8r9btqllF3zLyLBC38i1h/fUENt9
	 corQF7LWkH+HQnqaFLlwtDkVA4ZIlPtWTIv9WwfBwv3+XdDQDF1txI7K3MRMmTyStzvAB
	 Pq+PN8LgZDNIAKe0QuF7UyNERYW0/Uvxdk5ZXcN8Apt6AHgzwx2bywKRVp/2zlLECUU0f
	 wzh+Lclgh7/0S+35RsJQ8CJI20LAtJmxwX0kZNxCubiDZfxex407xqfaHyDeTxacLE2OR
	 g5hZIVnAg4a0YWFHSVkqHl++8/or4cODnp9SwoU0UC9rEBlnstkymdUYqvDl6dkd4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDyJa1PB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A763E606A322;
	Fri,  4 Dec 2026 11:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDyJa1PB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36951F000C2;
	Fri,  4 Dec 2026 11:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382618;
	bh=kk4pUsjq885/arCiFdCcNLHLttdVQG57Nwt/t8rqocM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nDyJa1PBqaZpbdjs0K5WVTBYqfz5RFQZQm9350wTTv2RBVQ08SCy6hlwBWcEUw4Go
	 O6aYGh2JGk1sb3vqaHeWKiTCw7TpU+2RI9ws6KVppJDr2RQGg3KPtWsUb+aztzQpdl
	 T9gdXXH60ZUzTmFhzg6t2QNa4A75lCaS/6vU8UKs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 530/703] selinux: check MAP_SHARED_VALIDATE mappings as shared
Date: Fri,  4 Dec 2026 19:07:09 +0900
Message-ID: <20261204100641.890083681@linuxfoundation.org>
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

From: Stephen Smalley <stephen.smalley.work@gmail.com>

commit beb0ae6bcd7505e2e61babe5d98a8dd3b3f03c7f upstream.

selinux_mmap_file() only recognizes MAP_SHARED as a shared mapping,
but MAP_SHARED_VALIDATE is also a shared mapping type. The mmap flags
reach this hook before the mm code processes the mapping type.

Consequently, a writable MAP_SHARED_VALIDATE mapping was failing to
check the file write permission at mmap time, and a writable
executable file mapping was wrongly checking process execmem
permission as if it were private.

Cc: stable@vger.kernel.org
Link: https://github.com/SELinuxProject/selinux-kernel/issues/78
Fixes: 1c9725974074 ("mm: introduce MAP_SHARED_VALIDATE, a mechanism to safely define new mmap flags")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -4152,8 +4152,11 @@ static int selinux_mmap_file(struct file
 			     unsigned long reqprot __always_unused,
 			     unsigned long prot, unsigned long flags)
 {
+	const unsigned long map_type = (flags & MAP_TYPE);
+
 	return selinux_mmap_file_common(file, prot,
-					(flags & MAP_TYPE) == MAP_SHARED,
+					(map_type == MAP_SHARED ||
+					 map_type == MAP_SHARED_VALIDATE),
 					false);
 }
 


