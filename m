Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439381;
	b=up5TIVADNIvEacvuKEZdBpIJNjwG279fx7a7PLtAdxJExYqYHC3atsVRP9zRwOJewBic
	 v5M/uoo8w7ebLRD4cPnqEhh1gIcGKytdawkAB5T8vkdWqbbXTQAryueSNZUAsAmTg6czq
	 vXgASPl7gYeM1Y2wL6lvaceQ6Gxd74GAxmUNlRqaqDB4ki0KrnKr0mQKgW4KAEvKsEfn2
	 jrqdDwblBX/ZUCv4nWiIkN2bEvHN2q5DGaAofOJCp4KDW9mhG2IPaCUPxL8ViGZgguBZo
	 10GFpUZ+11m+cfnlnWFilTcQGnZ9LoNon1nCrqXG6IuZpib7TpcYIVo4nQS1rLK9xCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjrWzFb1qNz5jYM1GImjHERL5m24CROtxCHJ/zEwHik=;
	b=pYs2SpPTrTA9km4WUovTfZNhj0moOZyoSVo8nnOY5Ypvt+f9DBAlYtREMbjNMULv+Ul1
	 lBSyU1/Ph1VnwiKZ4w6MF2jyfevMmPmrqVxujOp8+OVrLpHaqHHzrmJExUOJN+Dc71Rv8
	 vs695Xuz3nuqfG3dKveKVqDoWzbeyhpKa3nKCrDosw4NRO9CqvBOWOTJGD7Fke79bzaob
	 wkPndKH0y2u+eBgcy9jf16q4Beg5MyhLBO0ZI7+ZD9LLJ6Z00hozrtq91L5lCEkNzp1gW
	 OjxJCT5DI3EVoiCKX7DMX+uNNhUCHsoG5TFRd0zMxxUG/BMd0i4fwp0cTgC1cja3WXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ViUBha3n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5207606A31D;
	Wed, 16 Dec 2026 16:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ViUBha3n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DA11F00936;
	Wed, 16 Dec 2026 16:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439381;
	bh=QjrWzFb1qNz5jYM1GImjHERL5m24CROtxCHJ/zEwHik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViUBha3nI0trM7cfXnClKlaEFztXdtnxPC5PzggIiqhRu+LG7zy7UsiJ/8xt1+Bpl
	 Y2URYWo+STNd9XreP2NnLMIUYovp+IgDR0q8xBVyW9yrgaBc3XQzRhxYneIY0i+8uh
	 FQgGi1VOc2UAzn3pW0h1K9nOT3uqzo8aMFNcF/Zs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ingo Rohloff <ingo.rohloff@lauterbach.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 6.18 639/986] usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
Date: Wed, 16 Dec 2026 15:48:18 +0100
Message-ID: <20261216145344.214520685@linuxfoundation.org>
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

From: Ingo Rohloff <ingo.rohloff@lauterbach.com>

commit 101813b8015a53f0e7d118f4e201ec368e7902fa upstream.

This fixes commit 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime
handling").  The problem is that the previous patch calls mmgrab() for
reads and writes, but it only calls mmdrop() for reads.  So with each
completed async IO write (via an USB IN endpoint) the number of mm_count
increases.

Signed-off-by: Ingo Rohloff <ingo.rohloff@lauterbach.com>
Link: https://lore.kernel.org/r/20260901120908.14386-4-ingo.rohloff@lauterbach.com
Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
Cc: stable <stable@kernel.org>
Acked-by: Neill Kapron <nkapron@google.com>
Reviewed-by: Hongyu Xie <xiehongyu1@kylinos.cn>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261109103714.4000-1-ingo.rohloff@lauterbach.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_fs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -871,8 +871,8 @@ static void ffs_user_copy_worker(struct
 		} else {
 			ret = -EFAULT;
 		}
-		mmdrop(io_data->mm);
 	}
+	mmdrop(io_data->mm);
 
 	io_data->kiocb->ki_complete(io_data->kiocb, ret);
 


