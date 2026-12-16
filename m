Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439705;
	b=4bV5I4D86SFBwjPXuR1mOs1uoU0SFzkCrjEgw3XCSP9Nb55lPTciFfgp4WZ/lFPPA/nd
	 21WkSbI9mB6PSFrKbWZjUUevp873TrhpmdutBUm50oVMIqbrqw12YxW932sJPNJUlGhQ8
	 ZarwfDZvtxK9c6FJh2/IpxwyP+4uVL2L+4fGrsJ0xzACjSkoH+mG1bUlybduw4qC9UtVs
	 3alOfOZ2cArM0zayu0aTXHqIwSgtr/h9+Di56zQ8gttCxl6KdsunFZnp8Jh8soFCHHZDC
	 az8OUq4CdcqYgzfHMFhWY+Uz8PVPSQ6z4e3j8rVOg+/EcQAj0GwzIHboz4AehX5lGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i9G0wWMXB43zHhD/U+Cf+v2RMz5a8n+1M/0AQfYEblY=;
	b=fQkPi9v0riAqCxAbXsCMWcxvVeZ1U375bKHYRigsKHsGJF9cLl4OTnLew2lcN7yHam0o
	 ctQxRZOKq5+rsRer+V1T2+5szMiE2w2UC2ZjfVTehZE/gyOT5mDBqQI/VJvMSXM5X0na5
	 x5WAGVEER6xXmdBR360vHmsHTAxtBOR0k5cX/+j8Cb9ZjTLLpB9hYMWsnWPdYtzx0uC1G
	 xvKwDG5Kxk5cXc4oh9+EBpD06oy01hryhdPvQLMC4BLN7SCH9YNp3+D+Hp/oglbMxK+Xm
	 fOaaYMHjBrXJlM2HnBihenNOf5DzFywo0fTM6osJ1LovfDua4+gu9CZnN+cKXIFDN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXDD9lXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE3606A329;
	Wed, 16 Dec 2026 16:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXDD9lXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495B71F01562;
	Wed, 16 Dec 2026 16:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439704;
	bh=i9G0wWMXB43zHhD/U+Cf+v2RMz5a8n+1M/0AQfYEblY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXDD9lXEHqHDf3bnsBGtK5wbKt6f3slVq+izmLZ0+AnLU/IR1JYNIPXNxLOWq9pzt
	 v2k/q4hKiKUEmjLKJ04Qf7G0OY0o1XtMLF72KN1+ggn4rD7ub9nXM6uxF2thpssWPC
	 poWA9eEhO7AtqLtTn69OC9v9JnTEHgw6NP/5tBfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 791/986] nvme-tcp: avoid overflow in the R2T length check
Date: Wed, 16 Dec 2026 15:50:50 +0100
Message-ID: <20261216145347.881056852@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 08be423d20e892e2606172cf69015d34ac170786 upstream.

nvme_tcp_handle_r2t() checks the R2T length with

	if (unlikely(req->data_sent + r2t_length > req->data_len))

data_sent is a size_t, which is 32 bits wide on 32-bit architectures,
and r2t_length comes from the controller. A large r2t_length can make
the sum wrap around and pass the check. Compare against the remaining
length instead; data_sent never exceeds data_len, so the subtraction
cannot underflow.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -843,7 +843,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(req->data_sent + r2t_length > req->data_len)) {
+	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
 			rq->tag, r2t_length, req->data_len, req->data_sent);


