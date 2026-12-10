Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910319;
	b=n3ybXt4uwCJDIOiv+GTaUU0bcevv+WvHt/KnOfRCBB1RcmfEx6a+F0+YNV+Sdam41CGI
	 m+edII2qR7VV1Np5aQHXMpfLQnQr6N5+ViQzvrZ2SDAZnY+6f2YZ28pt0JAEeQHtKXX+y
	 ftns1vWh8ti9WorVknBclfkLPs9aT/qMR01NJavFsL42p3hHmIp0CvXP8CPFuBzA+exb0
	 rHiRUtWxA11UByrU3M+ldKM11Uanm4rw92p8uMdKwzYRXf4IKHPHRAL9y7kljG+w4GjEk
	 /aeSpDoFQZX2efZJVARMRQQPn33nYzLRqBcCBG4KJgjNgmOhgxdf9GE350T4x5ma+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Lue0aVPvZjUGCiiJU4sYN+HKf0YelUSJHt/evaNuBA=;
	b=yfpzhDRHP1eOymXMH82iDdROcMiVr//N98jtWRqaqEXg9rgIp0VBfJrRVoCrJSDFPB9o
	 LtU2wxx2joORl9CaGIrcXobF2NXK9n/ujCJZjIWCqE0DWuyZMEhedhVizvbmDsRJG4RYH
	 EGFFDQb1Ff1TON3yAwK/cGoLUkNCVv2q0SZ83t2E9f93c1A5GezJOTSlBEaTv9KK/i8oI
	 j4k6vFQj1zVSzzZ6G45WXjtOIYHFFbL6JeY9Pj0Hiv7mrxFAMMRbdhppCMleBWrQL6jN+
	 DfZAmzazgfKxuZciQshqMxGna1Jdxlu/qWOLHJ62cHVWI2MA/VcI0+X9D9CBR59j7Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oWmVVUHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015F7606A325;
	Thu, 10 Dec 2026 13:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oWmVVUHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54BF21F0092B;
	Thu, 10 Dec 2026 13:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910318;
	bh=1Lue0aVPvZjUGCiiJU4sYN+HKf0YelUSJHt/evaNuBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oWmVVUHXCBwUhvQMOKaysuipx/PBcwT/4lSASlMia2TNWMteuIVrKNys/MlPNDG5F
	 i0Lct/OXlDJcFlVxEXG2AWXsI3JQ3viAaP5Vrv1eb+wkFgaF0QLlAf4KPgme+uHc1q
	 ZPJU+TqvGRNct5ahqL/prwWFZHXWtqx9PgBtNv3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 069/509] nvmet: zero the reservation report tail beyond NUMD
Date: Thu, 10 Dec 2026 14:33:36 +0100
Message-ID: <20261210134025.168345458@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 781066b4224d6fab8523720e0689b224c54d3887 upstream.

The reservation report handler allocates a buffer of 4 * (NUMD + 1)
bytes and copies it to the command SGL, but the data is sent back to
the host using the SGL length, which is independent of NUMD. When the
host supplies a buffer larger than NUMD, the tail beyond the copied
data is returned uninitialised, leaking kernel heap contents to a
fabric host.

Zero the SGL tail beyond the transferred data, as the discovery log
page handler already does.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/pr.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -900,6 +900,9 @@ static void nvmet_execute_pr_report(stru
 
 	put_unaligned_le16(num_ctrls, data->regctl);
 	status = nvmet_copy_to_sgl(req, 0, data, num_bytes);
+	if (!status && req->transfer_len > num_bytes)
+		status = nvmet_zero_sgl(req, num_bytes,
+					req->transfer_len - num_bytes);
 	kfree(data);
 out:
 	nvmet_req_complete(req, status);


