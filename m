Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868718;
	b=XT96Ip1sqPb7j+mt20Dj/QXXAbndWWKUqKiKn7BH/vFNX8aMEzZ/vqxreFcR/k+Di7vs
	 mS/9otq3IXgK3lej4I92lhb+Rp1y3ZKkZBUS8VFlbm2s0igsz/vuVxFJcXLM8lFN43ks2
	 dGEs7sScvVhN0UBCJIILIn1pn9J0JsYR3KVz7fJId03MdZooWG5/ryR48iU2oP6oDuDxt
	 QdJreCbcii6p1yXGTmbX75/w6g5Cyu6TIgS0Qq1z2oMguIrRFj0hPbqFpfwyaXuFwonbi
	 27QN9lQBk2p1ft1D+EYXGqKEaakwbw9D3CTlKMruYszQbeknhQQXeHVmtnjqvN/DqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BG6DdpWtsEuX1t/qZC0sUCxLJ6dqXEaiqfqnK0CLK0=;
	b=qxwQ5LaAjxvR0bqsVCi90+PuYdthama/Bw5P4x2/4HEcrwzSc21CYljzMHyBWyScbyJM
	 2nSl5ZZoNVYj62SLCs4g61lhZF2+e7u1VttVrilkKeaW8TrHfsb4K+L66qp2ZM1WY3zoI
	 qkLO4+sLNla08Z/N8lWfc1FmxJmOlKE7aC1DG1j6DP80tHib2hlt6r2V0oQfiO9cYF1L7
	 frwr7XZktwcIie+cH/QzDQwXoQCQGF9mjjl0LqEqhRIAlsexovm6bwIunwXHFBrP3rVC9
	 32GAZtsO3FucCtZbtEHb4v4ZNREk++D38kOJFx10rOR5NPZj9otljItZpeE8VExq51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G+QXSmPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DD7606A31A;
	Mon, 21 Dec 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G+QXSmPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F49A1F000D9;
	Mon, 21 Dec 2026 15:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868718;
	bh=/BG6DdpWtsEuX1t/qZC0sUCxLJ6dqXEaiqfqnK0CLK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+QXSmPir5CviV9LZx3kJeaq7zgmm4D3mmijgm3XaZjiUxp+MZoAuqUVRCZDowK1Z
	 rkP05yyCR0X81gwKNnWIn3k8VmaTQH33PuCqxGuP+moTaKUALM6mzFPdKUYFfUkKcf
	 Gqel7g/ZT8DXdKW1PGkRWBpteq9Gkw5lvtLRLMFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 7.3 108/359] firewire: ohci: Cancel isochronous work before freeing context
Date: Mon, 21 Dec 2026 16:50:08 +0100
Message-ID: <20261221155108.574827430@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 8d1019d3c3b8f81d620a64e2f7d0e7a24ceb6b42 upstream.

Closing a FireWire device file without a prior stop ioctl calls
ohci_free_iso_context(), which stops the hardware context and frees the
DMA descriptors and header buffer without cancelling base->work.  A
pending or running isochronous work item can then dereference freed DMA
descriptors, a NULL header pointer, or the freed client context.

Call disable_work_sync(&base->work) after ohci_stop_iso() and before
releasing context resources in ohci_free_iso_context().

Fixes: 5390813c34d7 ("firewire: ohci: operate IT/IR events in sleepable work process instead of tasklet softIRQ")
Closes: https://sashiko.dev/#/bug/linux-0c5cd604-ac91-4eff-9f79-d0184ce723a3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261211095650.3293141-8-lee@kernel.org
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/ohci.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3144,6 +3144,7 @@ static void ohci_free_iso_context(struct
 	int index;
 
 	ohci_stop_iso(base);
+	disable_work_sync(&base->work);
 	context_release(&ctx->context);
 
 	if (base->type != FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {


