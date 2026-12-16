Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436082;
	b=hfzJCbOdwOWYk/cmCFig56VcP8OACdeqx2Vv2Jjegak4yDN/5cMTT9qsdqU8tHnvAPUE
	 6einoCDK40ExPkAcXlwXuE4VqAq6d3yU6ys1EHw59QUxnYAUTzVoE5oSCCjOIxiZsjES+
	 MIX8rnL4ueZDwfEQfK9IiKY6uYoWg2yuWTKPaScjpRWU5SdnhpdKylo3sceDeEgdzcLgn
	 8pBoZTC1/aee7BnhdWhI96vhrztH5zcsfDAQz81x1FUhjiKIIOgz9H9moMAbRPIf8OhOq
	 n5fthGmK6Ekh6VnQKB5oBuWjGY5jfaY7EAaJwHzXUGCWbwKWl0vsNHYIOTG9lNS6J/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/R5bE3Txb+W3OOlNPJDtR3DCbbxzCcb9QMTJ7ACRtQE=;
	b=It4JzgA3QogRUDoji7JkLHXsWV7ZqfhoPqCjR7TGIAtOUl2htGLyW87WWP58+4k7LzDR
	 e8lTgcgRR1GENCiU/22/gF/HsdikXFNDhwMiCEd0IiDKSJxZf7HROq0k+2KewLlu1nSDv
	 C6cAxGE4WDEiVL2IFy2AsXIQ36GG2B1Qo/sZVr64DsJswKK18MDF7Y2q8o1KQlm3c0aUD
	 p1f2vdI9W5sBzN3qpFNfpaYdYI7u+O/l7/1L0rbmEDpS+PnjDgGFsMeMuSwz11Ir/WS5g
	 To42U0X9e2eKzTDUCQTHdw5JKerD4VHytb6BjWfxgXz2RpHMMgYmyrx0pgOiDLevPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LibzaYgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00561606A320;
	Wed, 16 Dec 2026 15:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LibzaYgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531981F01562;
	Wed, 16 Dec 2026 15:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436081;
	bh=/R5bE3Txb+W3OOlNPJDtR3DCbbxzCcb9QMTJ7ACRtQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LibzaYgj/1mRZFOYPJqNRxZb/65dpaN04RmQvphzxo+D3SYmdoeXgAcvWTMatW82K
	 UujJiQ2WXMCqu5DGHo+puKwyJSCEWDLGjymvyuzF3lO4i037E+u2PV4Jm7a3pc7iWb
	 f92PHKKrpldB0RIjtvmMITYd1AHu3oNACaf2PUwE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0902/1124] memstick: mspro_block: dont hand a finished request back to the host
Date: Wed, 16 Dec 2026 15:50:43 +0100
Message-ID: <20261216145405.386298504@linuxfoundation.org>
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

From: Ho Jie Feng <hjf3108@gmail.com>

commit e9003c64510d41ffd1cd4ae1bae11648571587c1 upstream.

When a block request ends, mspro_block_complete_req() clears
msb->block_req, completes card->mrq_complete and returns 0.
Host drivers take a 0 return from memstick_next_req() to mean that
*mrq holds a new request, so the host issues card->current_mrq again
even though it has already finished.

At the same time, msb->block_req being NULL allows mspro_queue_rq() to
pass the check and queue another request, causing a race condition
that rewrites card->current_mrq while the host is executing it.

Return -EAGAIN instead, as the function already does when there is no
block request.

Fixes: d0be12274dad ("mspro_block: convert to blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/mspro_block.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -706,6 +706,8 @@ static int mspro_block_complete_req(stru
 			__blk_mq_end_request(msb->block_req,
 						errno_to_blk_status(error));
 			msb->block_req = NULL;
+			if (!error)
+				error = -EAGAIN;
 		}
 	} else {
 		if (!error)


