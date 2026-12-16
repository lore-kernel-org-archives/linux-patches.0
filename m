Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435704;
	b=vw9vp2HceNFVuRzXOupAiUu55w01POKVwOpsdXw3671DGjBOl1oSrZlSvAT09vvriAL8
	 Y/ApnyTdK0B6Ab/XSNSQVNy7RfpOKW2C6HNFZNpb9n8ODHlO3Ae+f5KWa04aWI3HiXWOf
	 R3L6uQ9UzCeWPwDaj48j/XzRlQIin3ZtiJxOZSypw7gaBaFa9D7tyP9mCXPzjqAw8BPAK
	 eO4fOqQpbS4tjkmPHINWHNYVFe7EVpx39vAakAfPArYg1KUd+p8CryGUgQcPmAkCcfPrP
	 9iqS4H6ADLOTO7Qg4cezLHvWXYYY8/hL970tH0dFy5kjvba4e4dCsSY6VHZRJVLexrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjgbnkJfLacQEqwT+/lZ4w8cnyPvW9TvbqwFpJDw7nI=;
	b=Gz9DynZsMRWq0+DgSIsAxVEehpl2izz8n5UzM9nJPbFY/G/qasThzCZprs4y7j7e0cvu
	 8RvygCR06hdHRv/oSF676O86L0NGdGGRVhGCKGhUaQ4aP7WIuyP0FuRTs+coD7SV3oo3x
	 IsCFpCr2jmpBi1aalGVEgmCpFe15IeyZnjGFFVeFqYDeuJvVNSK4ipWJ5EMm6QALaeiXR
	 zM1Bkd2Zmbq1ZdPGiZ70u+BfkJ1vqcikYUIhsDujSnG/P0LP+WX4wYPcPGjN51hM9PDK4
	 pDBpjJx9Tqu0d+60H+BBVnLqoMpK2ItYrVsm3D1dJYzHzGqATD1lKoi8UTchdoGu1KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZ2DJ9K1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5450606A320;
	Wed, 16 Dec 2026 15:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZ2DJ9K1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4553A1F00936;
	Wed, 16 Dec 2026 15:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435703;
	bh=HjgbnkJfLacQEqwT+/lZ4w8cnyPvW9TvbqwFpJDw7nI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZ2DJ9K1xAGvzaNxZsNWXHhV5VWjwJj7ekCENp9vpN+hUAkyEirMQA01Ca0o4fmJd
	 k7pje3pPvbwjA2xqY2gGbjBt0dWZFk7L6gZVfHOYVfHvTsiUnF4+H8rdhnTXNmSzaU
	 tyla2aKL9YRpsXJXU0L1pLf14lzaZYW64HGf324Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dinh Nguyen <dinguyen@kernel.org>
Subject: [PATCH 7.3 0795/1124] firmware: stratix10-svc: Use proper atomic to fix possible double free
Date: Wed, 16 Dec 2026 15:48:56 +0100
Message-ID: <20261216145402.735287439@linuxfoundation.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

commit 4b00d3b2f84324af9732d663cf0d228a074a37b1 upstream.

Doing atomic_dec() and then separate atomic_read() leaves small race
window leading to double free in stratix10_svc_remove_async_client():

CPU 0                               CPU 1
=====                               =====
refcount == 2

stratix10_svc_remove_async_client() stratix10_svc_remove_async_client()
atomic_dec(&refcount);
                                    atomic_dec(&refcount);
if (atomic_read(&refcount) == 0)
  kfree(achan);
                                    if (atomic_read(&refcount) == 0)
                                      kfree(achan); // double free

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-506b1474-e503-4085-b62a-929cde036317
Fixes: bcb9f4f07061 ("firmware: stratix10-svc: Add support for async communication")
Cc: stable@vger.kernel.org
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dinh Nguyen <dinguyen@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/stratix10-svc.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -1302,8 +1302,7 @@ int stratix10_svc_remove_async_client(st
 	}
 
 	if (achan == actrl->common_async_chan) {
-		atomic_dec(&actrl->common_achan_refcount);
-		if (atomic_read(&actrl->common_achan_refcount) == 0) {
+		if (atomic_dec_and_test(&actrl->common_achan_refcount)) {
 			ida_destroy(&achan->job_id_pool);
 			ida_free(&actrl->async_id_pool,
 				 achan->async_client_id);


