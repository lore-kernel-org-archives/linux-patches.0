Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442257;
	b=K03ybr3A6ZyWfI2K4V6wwti19b2DwpFQO9r2/JoghuAp1U2pe/J+XIj8v8+ZxfskCRtV
	 B+xaGQxRYmeH152lSV6eE2Z0ew2Z8YHmCn2ZhGaP+X2ucBpPVHJ3nNzQ4HmT5DAhcjcAZ
	 g3mm3QK5+ARnxsl+9Eo/K3oPgGGGZiY6GR/FCOyjrlPbcS0e4w83LRnY/8jR+VtV9IaeU
	 wlV1KcvQvDSsNGxk1ue0UffbqJDKesklLNl7TdwHj7I8FiY6KuSntMN6tfqrt1RIp1bb1
	 bpNbV6C/gfw1HcMMnH4WwL2a9H/fjVjE8HAdJ/Aj2SQsUrJIPgwx/5Dqd8DGb56iVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oy3NF/43sZNKs+nvfgnmoowu71GcCloG10embm0TnXA=;
	b=yxaD4LKgA2HIcBOHE1JcAnEwGl8VcH3vXZysGZDIX+CGsiltF1DwNu76OhvQihqAZ63+
	 S/XLfhcOY4Yp/wIqT1rt80ffjMkMH6gD3MaOHY8YyYv8h4nsF1aLA7/hLhsejMZ/wwVyf
	 pvyAT3SZozsBLRLonBHshpx7GQltPh1vsixNNR56nNCqiNBKz2gVV4/nmABw6Zda/6/0I
	 ewUEbd/4p7JZ2h+ArsiWZexnzlWctZw+GsqLzVvp2QlcDLehyRMHoMY8cw/0QmApWgyPp
	 jI4z7OUeHzlrW56+QG+lICmciHB06LNyNLvCMJfR4NQzhfyNUUOo3MG6SgicrdqElig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="x5/mMY8L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1867F606A31D;
	Wed, 16 Dec 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5/mMY8L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB9D1F00936;
	Wed, 16 Dec 2026 17:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442256;
	bh=oy3NF/43sZNKs+nvfgnmoowu71GcCloG10embm0TnXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x5/mMY8LThEHjSCmeSwlbrh2c4UOalAaEfAgfWQav2xAt8jkKoeH1eWyEXhF2b/R9
	 PPgd+O7qtTPUkOAllb/zJHXFLLi0UydLiI2XIGxOkk5/Hhd6w3+90CfbmpJlTz0IVz
	 6ZAl1Fo/yiC6rr+3vumiOZtOQ0lthP2h/tljj3Qc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 6.12 678/747] mm/damon/core: do not overwrite wmarks.activated in damos_commit()
Date: Wed, 16 Dec 2026 15:52:28 +0100
Message-ID: <20261216145323.635818215@linuxfoundation.org>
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

From: Yifan Feng <evanfengff@gmail.com>

commit b79fa4777f2ba7a077321ce8585a0c9bdad84b9f upstream.

damos_commit() copies the whole wmarks struct from the source scheme,
including the private 'activated' field.  The source scheme is a new
one, so the field is always true there.

As a result, a commit turns on a scheme that the watermarks turned off.
If the metric is between mid and high at that time, the scheme keeps
running, though it should stay off until the metric goes below mid.
DAMON_RECLAIM and DAMON_LRU_SORT use the same path for commit_inputs.

Save 'activated' before the copy and restore it after.  Do not restore
it for DAMOS_WMARK_NONE, because nothing sets it again in that case and
the scheme would stay off.

Link: https://patch.msgid.link/20261123150049.81317-4-sj@kernel.org
Fixes: 9cb3d0b9dfce ("mm/damon/core: implement DAMON context commit function")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.11.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/damon/core.c |    3 +++
 1 file changed, 3 insertions(+)
---
 mm/damon/core.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -850,6 +850,7 @@ static struct damos *damon_nth_scheme(in
 
 static int damos_commit(struct damos *dst, struct damos *src)
 {
+	bool activated = dst->wmarks.activated;
 	int err;
 
 	dst->pattern = src->pattern;
@@ -861,6 +862,8 @@ static int damos_commit(struct damos *ds
 		return err;
 
 	dst->wmarks = src->wmarks;
+	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
+		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
 
 	err = damos_commit_filters(dst, src);


