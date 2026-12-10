Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911791;
	b=ihNUkVv/Y23tHbms7k2kLfGU3uS4UGhBEJzfguB9S+3qGOTsXr8AHX1aIqqYUTMMhUqs
	 jmVNciKLeSbSJK832mNx44ZdVvsBIIlQZAdrY7Fdeqqn7j61u7dqyMzjL7kjj3gFSUxub
	 1jOfbuA6X10mpvj5ntb5x/mEqBlVC09cvoMs2vIH792pZzrEtT4Rni/a8dF4kkApSSF74
	 NMAlJ+mXl1iapdoeupAdTSKuCjgP1uE1GxT8JBbiT1tM8veKON9/Vj1q1cH6e4rsNPDpr
	 lTu1sbYOsWRJuz1mO9+SjFuABPtwMFJpljAIUpZvoKAbsPXl6dfHzZuWfD+ldZhzmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBkMIygleFcN6QQdnlGaebm1zACZ8deeXDJrUoOWOEs=;
	b=bBKVQZv0ZmRXQO3/bxe81bMpeHFG7zeqF43JHxs+gX5sgiMBsl1e4g8lnKcXX/qX6VQL
	 6/OvhDVqrEWySJ+jTAJj5Z8PiMn0QWPnZgO8Ac9GrPFoJMtTuiNUGNJTpdNxT/UEz3shb
	 TN38JCMuZcSZ317WZVQxG3vpwMh72NxU4jXlc0h0rAJM5MrfUGbxM3fjenIwUGmsjeerW
	 RATXSLNaRuvNz2N5tb8HBS5XDTkK2IfeTmJwz546zrI0LrGX96keHq4QzAPj/q6785zjq
	 tMSh7+33l4hKGfjBVh+5Hn9nCAJ/tH7XrErL5K3g0sHy/m0XSPcTmHSAKBxRrWyAUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l81+mQyc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97705606A31D;
	Thu, 10 Dec 2026 14:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l81+mQyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92551F00936;
	Thu, 10 Dec 2026 14:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911791;
	bh=fBkMIygleFcN6QQdnlGaebm1zACZ8deeXDJrUoOWOEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l81+mQycYiNc6MyVnub0+tp1FzwGnf99WjrfBDyQJLhKSHlvmtC2HkZ4QcV9xOz8Y
	 LrDk7wWcwjCGFwW+2XP+AnRtIhAWQs6zANiSqXjUBVwTGbLPkFRyvUChWHt8HF5bG0
	 /YmmxkF6PYOvoB34M5O75Ni3bECtXhuKDL7Hw+PE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 084/588] nvmet: validate the LBA format count of a passthrough namespace
Date: Thu, 10 Dec 2026 14:32:36 +0100
Message-ID: <20261210134034.244319290@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 063f5831d8c123d28967568768cf30255741e28c upstream.

nvmet_passthru_override_id_ns() clears the metadata size of every LBA
format reported by the backing controller:

	for (i = 0; i < (id->nlbaf + 1); i++)
		if (id->lbaf[i].ms)
			memset(&id->lbaf[i], 0, sizeof(id->lbaf[i]));

The Identify Namespace data comes from the backing controller and nlbaf
is a u8 in that structure, while the LBA format table has only 64
entries.  A broken or malicious backing controller can report nlbaf =
0xff, which makes the loop clear the vendor specific fields that follow
the LBA format table and return an inconsistent identify structure to
the host, e.g. a format count that does not match the table.

Reject such an identify data structure and return an internal error
instead of rewriting unrelated fields.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/passthru.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -195,6 +195,11 @@ static u16 nvmet_passthru_override_id_ns
 	if (status)
 		goto out_free;
 
+	if (id->nlbaf >= ARRAY_SIZE(id->lbaf)) {
+		status = NVME_SC_INTERNAL;
+		goto out_free;
+	}
+
 	for (i = 0; i < (id->nlbaf + 1); i++)
 		if (id->lbaf[i].ms)
 			memset(&id->lbaf[i], 0, sizeof(id->lbaf[i]));


