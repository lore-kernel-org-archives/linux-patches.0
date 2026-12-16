Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443674;
	b=5bTW0lO1zrsUQ4Z+Rc8BXBTMKrAJajOCP22kPigabrJwh5jWazIcRyRUz2tngDoNMxwo
	 +vKOO6NwRLWajPeGfXw+gVMb38fXYE9mlVwsFb7LklPAPUfeXi1wE7hijD1XMn2hjUlq0
	 1nhbrquxjg5PUo4qZlOpZpaO8g0VD5GEwzLNF7LjHlF2RTrEQrppBmzWs2b//qddfDKlO
	 +ciiguokCIt8yH/qKA0uurtWBFFrNnhMrvfymTi64hfxvUfpocn5ZUuEoo+YtMz7cOYeb
	 wYEMxJ8LimCea09YNSCc92PTX3ajtlkLWuppT2ZID4LRXai+GpVLm5/+bkD0ScfMKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BVrBjHHMqrmJ59cCmwDdVPkb/lbWuamJNPwe5MvfBS0=;
	b=kpiVqNUB3UaXivC7pOlZNgEQC7my5VIxip4UoWu+qdCrxhUG8NQtoIywHFXfIlFHV+9i
	 1SBsFgMtl5bKGfV7PVBu/ml/PaTASjE9U7YfyEgPRKvpq/YQTnxXCtgTFmCmTJLDv6H/n
	 5JHaUa8IyX/uGnbuCV/y+vyEDxVa/W5AoLYFYPs9kLHTN1LNYXdDJJGx18hPPDUe4UNE+
	 xAwDnQwCHgdfKh13xwhAUdd8AMu7N+UHQ/dtRW2nCfSAlNqYAhDq4j/BS13NdY6pyhHTM
	 1ogWe3uAIDs1QaN6tHw/EPUhdlJIGUmCjEieuOromLjmSzcbIBUQLWe1fs3KqcijQUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NHJM19dP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CE0606A320;
	Wed, 16 Dec 2026 17:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NHJM19dP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1571F00936;
	Wed, 16 Dec 2026 17:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443674;
	bh=BVrBjHHMqrmJ59cCmwDdVPkb/lbWuamJNPwe5MvfBS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NHJM19dPkxgVwwQCF6L06Y5jKKD0pKv8AP/w1B5NkgnL9IlbrFYK6f3S1uu+V8GVJ
	 5LcI/P6ca2eP+Pa/eqTms3WRCUKveiidBGxYRquK6y5u8FaeqkzuoTfHJ8u17wM3nt
	 k1VRRp6z0Gg9lq0gHeBoAFNC45G39m8/yaiwv3Jw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bingquan Chen <patzilla007@gmail.com>,
	stable <stable@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.6 470/631] usb: gadget: configfs: zero-terminate Unicode property data
Date: Wed, 16 Dec 2026 15:50:46 +0100
Message-ID: <20261216145306.550091051@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>

commit 7a7d9a926501ff2c7a11d5cbd86d20b305b71bea upstream.

Unicode extended properties account for a trailing UTF-16 NUL in
data_len.  The show and descriptor paths consequently consume one more
source byte than ext_prop_data_store() allocates, exposing the byte
immediately after the allocation.

Allocate an additional zeroed byte for the source string.  This preserves
the descriptor length, supplies the terminator expected by both consumers,
and prevents the one-byte out-of-bounds read.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Reported-by: Bingquan Chen <patzilla007@gmail.com>
Link: https://lore.kernel.org/all/20260421141010.5607-1-patzilla007@gmail.com/
Cc: stable <stable@kernel.org>
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20260915040725.2421387-1-qwe.aldo@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/configfs.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1348,9 +1348,10 @@ static ssize_t ext_prop_data_store(struc
 
 	if (page[len - 1] == '\n' || page[len - 1] == '\0')
 		--len;
-	new_data = kmemdup(page, len, GFP_KERNEL);
+	new_data = kzalloc(len + 1, GFP_KERNEL);
 	if (!new_data)
 		return -ENOMEM;
+	memcpy(new_data, page, len);
 
 	if (desc->opts_mutex)
 		mutex_lock(desc->opts_mutex);


