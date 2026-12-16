Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442323;
	b=zmWIGJOSJPhygrJNqT4yqqVUoM0iATUFy2LfIJfUSnaGucYsE0D++EpmrvM4+oQDR58b
	 2ZBI8rIi7bwe7C4MaW1agwlcH9/JxGtYT9BDS9rEc7EnO4NrqnJEKPX3Cj8Rk0ZOvqzjv
	 1TjBojMChEWQ3p5xBPDmwl2Eup3Ml541jrPeHGSrddAe56VsxkwMUhm0OqYmnKzUyQzTx
	 P62J5bRNBTxZaXRuIUkrNvcop/nmixkudklvvjy4+mPKvZgE6IQ+0G1ztBIb8MOLbcAnr
	 +FJchyQfWVv4CwSPGeKs9xDiRFoKE4fR9SPTl7NAaUakhHHqWl6qzUrEf+Vpb2LOjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADVwfCm0RVzu83QBjHL2zSSvqcldcYrSLyMo4EYi6BI=;
	b=jlsmZvzX+Hkh+MFPSFjdKurE3HpaQux1GvCgJ1PD+aAFUTVOcaOQV3tD15eES/lRtHSd
	 anU12GhpqzZt2iyuZfS6+kxV3Z7zOp5WTwNv81zt/btSgMNP8wD37s7145imGKSyMsnwO
	 Ks7PiGkEQFVXDSjUUC2KYyZGvwi8gzBeoOzi/FJTDRkouOhLmrkM98eFUXjIfMlNabtZr
	 espsWBU0bCcYaTTu+lYIUIZxbbS957wb9Q05kUhtDwebmiEQruUuDd3eT90sDE9JjkTeF
	 qBbqAQlmUxA6MOwDX3mQJcSNsNzFY7X140kEoTaTJ7ymeGIBuRQ2MKzie4BYNA75QGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9SgAbXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F50606A31D;
	Wed, 16 Dec 2026 17:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9SgAbXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74841F01570;
	Wed, 16 Dec 2026 17:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442323;
	bh=ADVwfCm0RVzu83QBjHL2zSSvqcldcYrSLyMo4EYi6BI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9SgAbXQD+hwDMjlkz/khbt8pg0yPjo2teJfIJhAOFagWDpEq5urCwxv5va8GsQui
	 luPlaQ/iqlwxlCxJzjbMIVi8zYHhMC7g95NBc6sj1jWKc/MDPbkTP+ZeKyR2Be8T47
	 kgCO+zZ4ADkrwiTNDmK3rkVieg4QJocLs6oQMhHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12 740/747] smb: client: fix shift of SID authority[0] in sid_to_key_str()
Date: Wed, 16 Dec 2026 15:53:30 +0100
Message-ID: <20261216145325.097451538@linuxfoundation.org>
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

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

commit b2599ac91a8f489e7c65e3adf999d48cf060173b upstream.

sid_to_key_str() builds the description of the cifs.idmap key from a
SID. The identifier authority is a 48-bit big-endian number held in six
bytes, and the function assembles it by shifting authority[5]..[1] by 0,
8, 16, 24 and 32 bits. authority[0] is then shifted by 48 instead of 40,
which leaves bits 40-47 empty and puts the top byte in bits 48-55.

A SID whose first authority byte is not zero is therefore converted to
the wrong string, and the idmap upcall is asked to map a SID other than
the one the server sent.

The value can also need 14 hex digits, while SID_STRING_BASE_SIZE
reserves room for "-0x" plus 12. With a revision of two or three digits
the string no longer fits and sprintf() writes one or two bytes past
the size requested from kmalloc().

Shift authority[0] by 40 so that the authority is the 48-bit value the
comment and the buffer size expect.

Found by a static analysis tool.

Fixes: 193cdd8a2930 ("cifs: fix SID binary to string conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifsacl.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -149,7 +149,7 @@ sid_to_key_str(struct smb_sid *sidptr, u
 	id_auth_val |= (unsigned long long)sidptr->authority[3] << 16;
 	id_auth_val |= (unsigned long long)sidptr->authority[2] << 24;
 	id_auth_val |= (unsigned long long)sidptr->authority[1] << 32;
-	id_auth_val |= (unsigned long long)sidptr->authority[0] << 48;
+	id_auth_val |= (unsigned long long)sidptr->authority[0] << 40;
 
 	/*
 	 * MS-DTYP states that if the authority is >= 2^32, then it should be


